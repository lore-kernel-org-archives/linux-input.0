Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.134.164.104
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798884851;
	b=Mdy6R9DiPooGGY5zG1eKNQ0brHGQ9XIw9gkGI7jWAY2imRllf6zVyqmZ4cHPowk0Wr6o
	 d/+RDWXIP5qpRjOicfThgcyLuJpf1ikaYkndI8rrhL7ryV+CqLagbS1/oAddGBf3pLHBK
	 jqxrNhTYxDnRiqW3JjMyanVEeUBx0WCOelYYsdByZI7sEb977dj8HzKqcYTuSwNdRpEas
	 6kFgxVDYLZ/gjo21Rf/QA+DCQHLg8oOJE9m0njoD58u6d3M3Uz0Yh4Lom4PoclBnMK0Jf
	 hyStNHpzBo2nGELEbTKVJgCbjnuBwmzs6j3pBlPx3rZFQNnqC+/pc3KNcYe2XLDviSQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798884851;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:Received:Date:From:To:cc:Subject:Message-ID:
	 MIME-Version:Content-Type;
	bh=aPwSopBkRuD0tjejCrPRbXvJrUrqlVECjKiveR4Drg0=;
	b=AQvX6kft+/Rlt8/jH0/GWU2hTfmUZrF0s7I7isz3Fxr/OgtOOnot0kmx7vT3Zc+Y8Un7
	 ZzV/KRhev29vkMigh8L3l2Qs46oqjxmN6iB6C6CfWE4KIH1jjEu4j1dPDEa4cokYnpmV6
	 SbHcs66JJpg3tozuidCkESkxYBucncTAAAT0YzesirfFT2dsIcocz7QTbVJtoPMs5JIh4
	 8ByXFKDOmHgSf6dK/lebbEsuRLF2e6Ys4MgkMmp6PQruXRZHO2RWFAqiuMMWTSSutynyE
	 EJv3EC51xI8WWFtiMLKCtl7e7nHK86RLpaZwGA9XzXCUnT/pQiVP2fiV7Ow8JJxZ4dQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=inria.fr;
	spf=pass smtp.mailfrom=inria.fr;
	dkim=pass header.d=inria.fr header.i=@inria.fr header.a=rsa-sha256 header.s=dc header.b=S8eVhO5Z;
	arc=none smtp.remote-ip=192.134.164.104
Received: from mail3-relais-sop.national.inria.fr (mail3-relais-sop.national.inria.fr [192.134.164.104])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 506AD606A686;
	Sat,  2 Jan 2027 10:14:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 506AD606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=inria.fr
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=inria.fr
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=inria.fr header.i=@inria.fr header.a=rsa-sha256 header.s=dc header.b=S8eVhO5Z
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=inria.fr; s=dc;
  h=date:from:to:cc:subject:message-id:mime-version;
  bh=aPwSopBkRuD0tjejCrPRbXvJrUrqlVECjKiveR4Drg0=;
  b=S8eVhO5ZFYnInXcDisffwYRbXtYRbU+EuHHYUOfkbpCLWYQeuyleZ4A+
   MD3xMihGjRoFDJFCd9GTj0C9lUBS7f5pO3SJFcLImfJvUi4CXzjawD8kY
   BI6XH+CcxWcOyYHeANEDqUmFBS/pynCcl1AxGDncTP63mRCGTRAAruRse
   Y=;
X-CSE-ConnectionGUID: FeXJz00iQ+K+rbbqHy9qZw==
X-CSE-MsgGUID: BnWgi47PQjCx3UlVZdygcg==
Authentication-Results: mail3-relais-sop.national.inria.fr; dkim=none (message not signed) header.i=none; spf=SoftFail smtp.mailfrom=julia.lawall@inria.fr; dmarc=fail (p=none dis=none) d=inria.fr
X-IronPort-AV: E=Sophos;i="6.29,142,1794870000"; 
   d="scan'208";a="166861893"
Received: from 88-188-149-159.subs.proxad.net (HELO hadrien.home) ([88.188.149.159])
  by mail3-relais-sop.national.inria.fr with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 02 Jan 2027 11:14:06 +0100
Date: Sat, 2 Jan 2027 11:14:06 +0100 (CET)
From: Julia Lawall <julia.lawall@inria.fr>
To: Brahmajit Das <listout@listout.xyz>, jikos@kernel.org, bentiss@kernel.org
cc: oe-kbuild-all@lists.linux.dev, linux-input@vger.kernel.org, 
    linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2] HID: add Lenovo Legion M600s battery driver (fwd)
Message-ID: <7fab8975-7fa-3745-c95-a08c9c40bf2b@inria.fr>
X-Mailing-List: linux-input@vger.kernel.org
List-Id: <linux-input.vger.kernel.org>
List-Post: <mailto:linux-input@vger.kernel.org>
List-Help: <mailto:linux-input+help@vger.kernel.org>
List-Subscribe: <mailto:linux-input+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-input+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-input+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII

Using __must_hold allows clang to check callers.

julia

---------- Forwarded message ----------
Date: Sat, 2 Jan 2027 08:55:52 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com, Julia Lawall <julia.lawall@inria.fr>
Subject: Re: [PATCH v2] HID: add Lenovo Legion M600s battery driver

BCC: lkp@intel.com
CC: oe-kbuild-all@lists.linux.dev
In-Reply-To: <20261226023231.514759-1-listout@listout.xyz>
References: <20261226023231.514759-1-listout@listout.xyz>
TO: Brahmajit Das <listout@listout.xyz>
TO: jikos@kernel.org
TO: bentiss@kernel.org
CC: linux-input@vger.kernel.org
CC: linux-kernel@vger.kernel.org

Hi Brahmajit,

kernel test robot noticed the following build warnings:

[auto build test WARNING on hid/for-next]
[also build test WARNING on linus/master v7.4 next-20261229]
[cannot apply to linux-review/Brahmajit-Das/HID-add-Lenovo-Legion-M600s-battery-driver/20261225-233121]
[If your patch is applied to the wrong git tree, kindly drop us a note.
And when submitting patch, we suggest to use '--base' as documented in
https://git-scm.com/docs/git-format-patch#_base_tree_information]

url:    https://github.com/intel-lab-lkp/linux/commits/Brahmajit-Das/HID-add-Lenovo-Legion-M600s-battery-driver/20261226-080231
base:   https://git.kernel.org/pub/scm/linux/kernel/git/hid/hid.git for-next
patch link:    https://lore.kernel.org/r/20261226023231.514759-1-listout%40listout.xyz
patch subject: [PATCH v2] HID: add Lenovo Legion M600s battery driver
:::::: branch date: 7 days ago
:::::: commit date: 7 days ago
config: powerpc-randconfig-r2100-20261231 (https://download.01.org/0day-ci/archive/20270102/20270102085334.dvLrZoGV-lkp@intel.com/config)
compiler: clang version 24.0.0git (https://github.com/llvm/llvm-project 6fb355030bceb5b8d6740700b9202e2f3864d9a0)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Reported-by: Julia Lawall <julia.lawall@inria.fr>
| Closes: https://lore.kernel.org/r/20270102085334.dvLrZoGV-lkp@intel.com/

cocci warnings: (new ones prefixed by >>)
>> drivers/hid/hid-lenovo-legion-mouse.c:87:1-20: legion_mouse_cmd() asserts &lm->lock is held but lacks __must_hold(&lm->lock) or __must_hold_shared(&lm->lock)
>> drivers/hid/hid-lenovo-legion-mouse.c:136:1-20: legion_mouse_update_battery() asserts &lm->lock is held but lacks __must_hold(&lm->lock) or __must_hold_shared(&lm->lock)

vim +87 drivers/hid/hid-lenovo-legion-mouse.c

258f7b60e4f362 Brahmajit Das 2026-12-26   80
258f7b60e4f362 Brahmajit Das 2026-12-26   81  static int legion_mouse_cmd(struct legion_mouse *lm, u8 cmd, u8 *resp)
258f7b60e4f362 Brahmajit Das 2026-12-26   82  {
258f7b60e4f362 Brahmajit Das 2026-12-26   83  	unsigned long flags;
258f7b60e4f362 Brahmajit Das 2026-12-26   84  	u8 *buf;
258f7b60e4f362 Brahmajit Das 2026-12-26   85  	int ret;
258f7b60e4f362 Brahmajit Das 2026-12-26   86
258f7b60e4f362 Brahmajit Das 2026-12-26  @87  	lockdep_assert_held(&lm->lock);
258f7b60e4f362 Brahmajit Das 2026-12-26   88
258f7b60e4f362 Brahmajit Das 2026-12-26   89  	/* leading 0 = unnumbered report, stripped by the transport */
258f7b60e4f362 Brahmajit Das 2026-12-26   90  	buf = kzalloc(LEGION_REPORT_LEN + 1, GFP_KERNEL);
258f7b60e4f362 Brahmajit Das 2026-12-26   91  	if (!buf)
258f7b60e4f362 Brahmajit Das 2026-12-26   92  		return -ENOMEM;
258f7b60e4f362 Brahmajit Das 2026-12-26   93  	buf[1] = cmd;
258f7b60e4f362 Brahmajit Das 2026-12-26   94
258f7b60e4f362 Brahmajit Das 2026-12-26   95  	/* usbhid does not resume an autosuspended device for output reports */
258f7b60e4f362 Brahmajit Das 2026-12-26   96  	ret = hid_hw_power(lm->hdev, PM_HINT_FULLON);
258f7b60e4f362 Brahmajit Das 2026-12-26   97  	if (ret < 0) {
258f7b60e4f362 Brahmajit Das 2026-12-26   98  		kfree(buf);
258f7b60e4f362 Brahmajit Das 2026-12-26   99  		return ret;
258f7b60e4f362 Brahmajit Das 2026-12-26  100  	}
258f7b60e4f362 Brahmajit Das 2026-12-26  101
258f7b60e4f362 Brahmajit Das 2026-12-26  102  	spin_lock_irqsave(&lm->rx_lock, flags);
258f7b60e4f362 Brahmajit Das 2026-12-26  103  	reinit_completion(&lm->resp_done);
258f7b60e4f362 Brahmajit Das 2026-12-26  104  	lm->pending_cmd = cmd;
258f7b60e4f362 Brahmajit Das 2026-12-26  105  	spin_unlock_irqrestore(&lm->rx_lock, flags);
258f7b60e4f362 Brahmajit Das 2026-12-26  106
258f7b60e4f362 Brahmajit Das 2026-12-26  107  	ret = hid_hw_output_report(lm->hdev, buf, LEGION_REPORT_LEN + 1);
258f7b60e4f362 Brahmajit Das 2026-12-26  108  	kfree(buf);
258f7b60e4f362 Brahmajit Das 2026-12-26  109  	if (ret < 0)
258f7b60e4f362 Brahmajit Das 2026-12-26  110  		goto out;
258f7b60e4f362 Brahmajit Das 2026-12-26  111
258f7b60e4f362 Brahmajit Das 2026-12-26  112  	if (!wait_for_completion_timeout(&lm->resp_done,
258f7b60e4f362 Brahmajit Das 2026-12-26  113  					 msecs_to_jiffies(LEGION_CMD_TIMEOUT_MS))) {
258f7b60e4f362 Brahmajit Das 2026-12-26  114  		ret = -ETIMEDOUT;
258f7b60e4f362 Brahmajit Das 2026-12-26  115  		goto out;
258f7b60e4f362 Brahmajit Das 2026-12-26  116  	}
258f7b60e4f362 Brahmajit Das 2026-12-26  117
258f7b60e4f362 Brahmajit Das 2026-12-26  118  	spin_lock_irqsave(&lm->rx_lock, flags);
258f7b60e4f362 Brahmajit Das 2026-12-26  119  	memcpy(resp, lm->resp, sizeof(lm->resp));
258f7b60e4f362 Brahmajit Das 2026-12-26  120  	spin_unlock_irqrestore(&lm->rx_lock, flags);
258f7b60e4f362 Brahmajit Das 2026-12-26  121  	ret = 0;
258f7b60e4f362 Brahmajit Das 2026-12-26  122
258f7b60e4f362 Brahmajit Das 2026-12-26  123  out:
258f7b60e4f362 Brahmajit Das 2026-12-26  124  	spin_lock_irqsave(&lm->rx_lock, flags);
258f7b60e4f362 Brahmajit Das 2026-12-26  125  	lm->pending_cmd = 0;
258f7b60e4f362 Brahmajit Das 2026-12-26  126  	spin_unlock_irqrestore(&lm->rx_lock, flags);
258f7b60e4f362 Brahmajit Das 2026-12-26  127  	hid_hw_power(lm->hdev, PM_HINT_NORMAL);
258f7b60e4f362 Brahmajit Das 2026-12-26  128  	return ret;
258f7b60e4f362 Brahmajit Das 2026-12-26  129  }
258f7b60e4f362 Brahmajit Das 2026-12-26  130
258f7b60e4f362 Brahmajit Das 2026-12-26  131  static void legion_mouse_update_battery(struct legion_mouse *lm)
258f7b60e4f362 Brahmajit Das 2026-12-26  132  {
258f7b60e4f362 Brahmajit Das 2026-12-26  133  	u8 resp[8];
258f7b60e4f362 Brahmajit Das 2026-12-26  134  	int ret;
258f7b60e4f362 Brahmajit Das 2026-12-26  135
258f7b60e4f362 Brahmajit Das 2026-12-26 @136  	lockdep_assert_held(&lm->lock);
258f7b60e4f362 Brahmajit Das 2026-12-26  137
258f7b60e4f362 Brahmajit Das 2026-12-26  138  	/*
258f7b60e4f362 Brahmajit Das 2026-12-26  139  	 * Rate-limit queries rather than successes: a sleeping mouse does not
258f7b60e4f362 Brahmajit Das 2026-12-26  140  	 * answer, and every property read would otherwise wait for the timeout.
258f7b60e4f362 Brahmajit Das 2026-12-26  141  	 */
258f7b60e4f362 Brahmajit Das 2026-12-26  142  	if (lm->queried && time_before(jiffies, lm->last_query + LEGION_CACHE_TIME))
258f7b60e4f362 Brahmajit Das 2026-12-26  143  		return;
258f7b60e4f362 Brahmajit Das 2026-12-26  144
258f7b60e4f362 Brahmajit Das 2026-12-26  145  	lm->queried = true;
258f7b60e4f362 Brahmajit Das 2026-12-26  146  	lm->last_query = jiffies;
258f7b60e4f362 Brahmajit Das 2026-12-26  147
258f7b60e4f362 Brahmajit Das 2026-12-26  148  	ret = legion_mouse_cmd(lm, LEGION_CMD_BATTERY, resp);
258f7b60e4f362 Brahmajit Das 2026-12-26  149  	if (ret) {
258f7b60e4f362 Brahmajit Das 2026-12-26  150  		/* mouse asleep or out of range: keep the last known values */
258f7b60e4f362 Brahmajit Das 2026-12-26  151  		hid_dbg(lm->hdev, "battery query failed: %d\n", ret);
258f7b60e4f362 Brahmajit Das 2026-12-26  152  		return;
258f7b60e4f362 Brahmajit Das 2026-12-26  153  	}
258f7b60e4f362 Brahmajit Das 2026-12-26  154
258f7b60e4f362 Brahmajit Das 2026-12-26  155  	hid_dbg(lm->hdev, "battery response: %*ph\n", (int)sizeof(resp), resp);
258f7b60e4f362 Brahmajit Das 2026-12-26  156
258f7b60e4f362 Brahmajit Das 2026-12-26  157  	if (resp[1] != LEGION_STATUS_OK ||
258f7b60e4f362 Brahmajit Das 2026-12-26  158  	    FIELD_GET(LEGION_BATT_CAPACITY, resp[4]) > 100)
258f7b60e4f362 Brahmajit Das 2026-12-26  159  		return;
258f7b60e4f362 Brahmajit Das 2026-12-26  160
258f7b60e4f362 Brahmajit Das 2026-12-26  161  	lm->charging = resp[4] & LEGION_BATT_CHARGING;
258f7b60e4f362 Brahmajit Das 2026-12-26  162  	lm->capacity = FIELD_GET(LEGION_BATT_CAPACITY, resp[4]);
258f7b60e4f362 Brahmajit Das 2026-12-26  163  	lm->voltage_mv = get_unaligned_le16(&resp[2]);
258f7b60e4f362 Brahmajit Das 2026-12-26  164  	lm->valid = true;
258f7b60e4f362 Brahmajit Das 2026-12-26  165  }
258f7b60e4f362 Brahmajit Das 2026-12-26  166

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
