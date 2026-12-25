# frozen_string_literal: true

# Copyright (c) 2008-2013 Michael Dvorkin and contributors.
#
# Fat Free CRM is freely distributable under the terms of MIT license.
# See MIT-LICENSE file or http://www.opensource.org/licenses/mit-license.php
#------------------------------------------------------------------------------
require File.expand_path(File.dirname(__FILE__) + '/../../spec_helper')

describe "/campaigns/_metrics" do
  it "shows the conversion with its decimals" do
    render "campaigns/metrics", campaign: build_stubbed(:campaign, leads_count: 3, opportunities_count: 2)

    expect(rendered).to include("66.7%")
  end

  it "leaves the conversion out when there are no leads" do
    render "campaigns/metrics", campaign: build_stubbed(:campaign, target_conversion: nil, leads_count: 0, opportunities_count: 2)

    expect(rendered).not_to include("%")
  end
end
