Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=80.241.56.151
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798899021;
	b=CwFQNq7xpxZs3mIL6ocabO4nCEuvzDVwXQ9i4xgqWlEeAd7H+gpJlpzkvmExLgi8z6FL
	 c0jJjRAk94PpbFSyicVgqwG5gNuDmIOD0R4cUSCG8zEKwEc2yTFh8Lxs3pZFpc8JCl1Qi
	 cK4YqHeKb/hmTjXg5rq9Lqa1TjCB4rVsvs6Af7CtC2Bzf2MBJuI/8nikK99SzY7L9t+Vk
	 a5o29xMuvDuJFKHpf1txcp4mg+RRF7kmMy8qLkM0tFghFjaG8kUmNiKj8HwBZPY2zHBiD
	 hw4710hGq9sAfV7JiucOPJUzmslLHNOBGE88LXle3GnSd2aWq5Bvd5amHf9eJZXIlog==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798899021;
	h=DMARC-Filter:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To:
	 X-Rspamd-Queue-Id;
	bh=uHayafzNSwCKhh4FeUQ7s2YYyodiHzgK3MBapHdICyE=;
	b=tIes4EfJtftmBaa0qK/HYUBf42+CqMSjjswy9V4toj5HvKYGcSgMJCQC43TEPT66rkrk
	 alJ3BYeT1EKjENAY12gXd79AE3j6LjHUXlgv/4bmMzBM9jwRx85GbcQlBTnxViY6d9jo2
	 o+EfSPGr2+18RnYlwyHkghBtsBsfuDNomyeIUeGibakx3VfAwsBbMjuHssbgm48tDPU+v
	 tZyvrTJwEm69ApqVifw/z01cTfjG3vd0YRAI1WRWV1b4qvdRL3cONqg2g7JF07Fp4PoMY
	 ipftDoprPySR4KnbKZJlpvpyUbV+TrbYuP3/8WyqfwH2qDBGVgnWXzrMux6aoBi5zEw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=listout.xyz;
	spf=pass smtp.mailfrom=listout.xyz;
	arc=none smtp.remote-ip=80.241.56.151
Received: from mout-p-101.mailbox.org (mout-p-101.mailbox.org [80.241.56.151])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 864E8606A684;
	Sat,  2 Jan 2027 14:10:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 864E8606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=listout.xyz
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=listout.xyz
Received: from smtp2.mailbox.org (smtp2.mailbox.org [IPv6:2001:67c:2050:b231:465::2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by mout-p-101.mailbox.org (Postfix) with ESMTPS id 4k1jHn1tt3z8v8x;
	Sat, 02 Jan 2027 15:10:13 +0100 (CET)
Authentication-Results: outgoing_mbo_mout;
	dkim=none;
	spf=pass (outgoing_mbo_mout: domain of listout@listout.xyz designates 2001:67c:2050:b231:465::2 as permitted sender) smtp.mailfrom=listout@listout.xyz
Date: Sat, 2 Jan 2027 19:40:05 +0530
From: Brahmajit Das <listout@listout.xyz>
To: Julia Lawall <julia.lawall@inria.fr>
Cc: jikos@kernel.org, bentiss@kernel.org, oe-kbuild-all@lists.linux.dev, 
	linux-input@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2] HID: add Lenovo Legion M600s battery driver (fwd)
Message-ID: <azkFD8ChqtILXDsu@listout.xyz>
References: <7fab8975-7fa-3745-c95-a08c9c40bf2b@inria.fr>
X-Mailing-List: linux-input@vger.kernel.org
List-Id: <linux-input.vger.kernel.org>
List-Post: <mailto:linux-input@vger.kernel.org>
List-Help: <mailto:linux-input+help@vger.kernel.org>
List-Subscribe: <mailto:linux-input+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-input+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-input+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <7fab8975-7fa-3745-c95-a08c9c40bf2b@inria.fr>
X-Rspamd-Queue-Id: 4k1jHn1tt3z8v8x

On Sat, Jan 02, 2027 at 11:14:06 +0100, Julia Lawall wrote:
> Using __must_hold allows clang to check callers.
> 
> julia
> 
> ---------- Forwarded message ----------
> Date: Sat, 2 Jan 2027 08:55:52 +0100
> From: kernel test robot <lkp@intel.com>
> To: oe-kbuild@lists.linux.dev
> Cc: lkp@intel.com, Julia Lawall <julia.lawall@inria.fr>
> Subject: Re: [PATCH v2] HID: add Lenovo Legion M600s battery driver
> 
> BCC: lkp@intel.com
> CC: oe-kbuild-all@lists.linux.dev
> In-Reply-To: <20261226023231.514759-1-listout@listout.xyz>
> References: <20261226023231.514759-1-listout@listout.xyz>
> TO: Brahmajit Das <listout@listout.xyz>
> TO: jikos@kernel.org
> TO: bentiss@kernel.org
> CC: linux-input@vger.kernel.org
> CC: linux-kernel@vger.kernel.org
> 
> Hi Brahmajit,
> 
> kernel test robot noticed the following build warnings:
> 
> [auto build test WARNING on hid/for-next]
> [also build test WARNING on linus/master v7.4 next-20261229]
> [cannot apply to linux-review/Brahmajit-Das/HID-add-Lenovo-Legion-M600s-battery-driver/20261225-233121]
> [If your patch is applied to the wrong git tree, kindly drop us a note.
> And when submitting patch, we suggest to use '--base' as documented in
> https://git-scm.com/docs/git-format-patch#_base_tree_information]
> 
> url:    https://github.com/intel-lab-lkp/linux/commits/Brahmajit-Das/HID-add-Lenovo-Legion-M600s-battery-driver/20261226-080231
> base:   https://git.kernel.org/pub/scm/linux/kernel/git/hid/hid.git for-next
> patch link:    https://lore.kernel.org/r/20261226023231.514759-1-listout%40listout.xyz
> patch subject: [PATCH v2] HID: add Lenovo Legion M600s battery driver
> :::::: branch date: 7 days ago
> :::::: commit date: 7 days ago
> config: powerpc-randconfig-r2100-20261231 (https://download.01.org/0day-ci/archive/20270102/20270102085334.dvLrZoGV-lkp@intel.com/config)
> compiler: clang version 24.0.0git (https://github.com/llvm/llvm-project 6fb355030bceb5b8d6740700b9202e2f3864d9a0)
> 
> If you fix the issue in a separate patch/commit (i.e. not just a new version of
> the same patch/commit), kindly add following tags
> | Reported-by: kernel test robot <lkp@intel.com>
> | Reported-by: Julia Lawall <julia.lawall@inria.fr>
> | Closes: https://lore.kernel.org/r/20270102085334.dvLrZoGV-lkp@intel.com/
> 
> cocci warnings: (new ones prefixed by >>)
> >> drivers/hid/hid-lenovo-legion-mouse.c:87:1-20: legion_mouse_cmd() asserts &lm->lock is held but lacks __must_hold(&lm->lock) or __must_hold_shared(&lm->lock)
> >> drivers/hid/hid-lenovo-legion-mouse.c:136:1-20: legion_mouse_update_battery() asserts &lm->lock is held but lacks __must_hold(&lm->lock) or __must_hold_shared(&lm->lock)
> 
> vim +87 drivers/hid/hid-lenovo-legion-mouse.c
> 
> 258f7b60e4f362 Brahmajit Das 2026-12-26   80
> 258f7b60e4f362 Brahmajit Das 2026-12-26   81  static int legion_mouse_cmd(struct legion_mouse *lm, u8 cmd, u8 *resp)
> 258f7b60e4f362 Brahmajit Das 2026-12-26   82  {
...snip...
> 258f7b60e4f362 Brahmajit Das 2026-12-26  164  	lm->valid = true;
> 258f7b60e4f362 Brahmajit Das 2026-12-26  165  }
> 258f7b60e4f362 Brahmajit Das 2026-12-26  166
> 
> -- 
> 0-DAY CI Kernel Test Service
> https://github.com/intel/lkp-tests/wiki

Thanks, Julia. I've added __must_hold(&lm->lock) to legion_mouse_cmd()
and legion_mouse_update_battery(); it will be in v3.

-- 
Regards,
listout
