# frozen_string_literal: true

# Copyright (c) 2008-2013 Michael Dvorkin and contributors.
#
# Fat Free CRM is freely distributable under the terms of MIT license.
# See MIT-LICENSE file or http://www.opensource.org/licenses/mit-license.php
#------------------------------------------------------------------------------
require File.expand_path(File.dirname(__FILE__) + '/../../spec_helper')

describe "/campaigns/_sidebar_show" do
  include CampaignsHelper

  before { login }

  def render_sidebar(attributes)
    assign(:campaign, build_stubbed(:campaign, attributes))
    render
  end

  it "shows the conversion with its decimals and compares it with the target" do
    render_sidebar(leads_count: 3, opportunities_count: 1, target_conversion: 40)

    expect(rendered).to include("33.3%")
    expect(rendered).to include("(-16.7%)")
  end

  it "shows a conversion below 1% and the opportunities a target below 1% calls for" do
    render_sidebar(leads_count: 400, opportunities_count: 3, target_leads: 1000, target_conversion: 0.5)

    expect(rendered).to include("0.8%")
    expect(rendered).to include("(+50.0%)")
    expect(rendered).to have_tag("dt", text: "5")
  end
end
