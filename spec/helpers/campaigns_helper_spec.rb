# frozen_string_literal: true

# Copyright (c) 2008-2013 Michael Dvorkin and contributors.
#
# Fat Free CRM is freely distributable under the terms of MIT license.
# See MIT-LICENSE file or http://www.opensource.org/licenses/mit-license.php
#------------------------------------------------------------------------------
require File.expand_path(File.dirname(__FILE__) + '/../spec_helper')

describe CampaignsHelper do
  # Delete this example and add some real ones or delete this file
  it "should be included in the object returned by #helper" do
    included_modules = (class << helper; self; end).send :included_modules
    expect(included_modules).to include(CampaignsHelper)
  end

  describe "#performance" do
    it "keeps the decimals of the difference from the target" do
      expect(helper.performance(1, 3)).to include("(-66.7%)")
      expect(helper.performance(4, 3)).to include("(+33.3%)")
    end

    it "compares a rate below 1% with its target" do
      expect(helper.performance(0.75, 0.5)).to include("(+50.0%)")
      expect(helper.performance(0.25, 0.5)).to include("(-50.0%)")
    end

    it "is empty when there is no target or nothing to compare with it" do
      expect(helper.performance(3, nil)).to eq("")
      expect(helper.performance(3, 0)).to eq("")
      expect(helper.performance(nil, 3)).to eq("")
      expect(helper.performance(0, 3)).to eq("")
    end
  end
end
