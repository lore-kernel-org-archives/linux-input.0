Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797279031;
	b=YnvD30HatFXOajqy2h3vL4UoyvmpmjQ0RFD3MQ/aLFfKhmkKGkJp8zd0KEqHmQeLbwFv
	 ZLIgDWr91dHLAlzxifEVqbsK4B31Is5Gwxl8Vl7WYnH5pE/mU7VGOTGWZyc7TMNTKDAX9
	 uNWyN96svMNZnTNDEavXarSVMOLTxw1mLhWefvZ+TQjrBK6B1cQwwopvUI6+LvPd5DUt4
	 /V5s8nHm5fHBlxPeulS1qQ6x5ofZJZ7OyCfBpuryarc581+EpDWLT4zHXVWeiYO0qFhBb
	 qTfz0oyOSQOeqs2efXJsLGLqh3aE9hiKCYhBGU3zu0JrBwkFpuvPhvxxTP2sTeD/akA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797279031;
	h=Received:DKIM-Signature:Date:From:To:cc:Subject:In-Reply-To:
	 Message-ID:References:MIME-Version:Content-Type;
	bh=nPbuvSiKdFAevceC8Au2l76mtnrRy/NklB0j8tP3TTA=;
	b=kG2PtXUqMPguBx9/t+7HmrBvMrVzjfd7nlZm8X5xbWkBVhDGdK5TsDUg0qGgoEYp5wfW
	 Ie+pDQQFBzJZ/UVKsDKEkUnE9Qx06U9iWFf3nQY1/0QVJaNtymgxS5RoecYrq44e0oRpU
	 khb3oUrUVd6q/3pguICoovtuFNWzpdAKJ+1RBF/WhtpoVGfHlHAE/DsGWDBWgSzL09/uG
	 BLRa5meVCb7NWcdmQSAhvKn8ZiNp2MrGxrNMZ7Nc9A9+bhUOw7B4JdnJMcM3VzfGWMt49
	 kRgXFSlq6707Gq+rYu8i7KjLrCVkONzdlbkUwkN07YtE3gi/HE6vUqyEKScd5hq6L3w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hecAeVnP;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5BD32606A31D;
	Mon, 14 Dec 2026 20:10:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hecAeVnP
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6B6C61F00936;
	Mon, 14 Dec 2026 20:10:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797279031;
	bh=nPbuvSiKdFAevceC8Au2l76mtnrRy/NklB0j8tP3TTA=;
	h=Date:From:To:cc:Subject:In-Reply-To:References;
	b=hecAeVnP1a5PzxpXNTD/isN3JaTFaNtVgpGqrIT7yja5hW54UdG7U4o2RiY+Gx7k5
	 X8x8rOrFdngNkmaXC/I69vYU2Na1tPrEKU3dsfYyY8XB3upHa45zeMa0roMBU0dhev
	 vwSopeyv8ZovuijSnZADvAQTuffFkWXv/+HOnTHBRVJA7bhROtckMyJYOqbP4ntJZ8
	 1Bp/XIhcg6Y/S7Af9qstXqy9gFKxB8kqdlozud24HT3BdkOLG4KMOan2tWoMZfMgPB
	 dEDlM+DipPSi+YrCQVmxcmhFQI2FZazlIFm3FnlT4CJpWzTEjgr2KomxOk0fLcT94X
	 /j5XUdS5wZ6kA==
Date: Mon, 14 Dec 2026 21:10:28 +0100 (CET)
From: Jiri Kosina <jikos@kernel.org>
To: Lee Jones <lee@kernel.org>
cc: bpf@vger.kernel.org, linux-kernel@vger.kernel.org, 
    =?ISO-8859-2?Q?Barnab=E1s_P=F5cze?= <pobrn@protonmail.com>, 
    =?ISO-8859-15?Q?Beno=EEt_Sevens?= <bsevens@google.com>, 
    =?ISO-8859-15?Q?Filipe_La=EDns?= <lains@riseup.net>, 
    "He, Bo" <bo.he@intel.com>, "K. Y. Srinivasan" <kys@microsoft.com>, 
    "Zhang, Jun" <jun.zhang@intel.com>, vojtech@ucw.cz, 
    Andreas Gal <gal@cs.uni-magdeburg.de>, 
    Andy Shevchenko <andriy.shevchenko@intel.com>, 
    Bastien Nocera <hadess@hadess.net>, 
    Benjamin Tissoires <bentiss@kernel.org>, 
    Charles Wang <charles.goodix@gmail.com>, Dexuan Cui <decui@microsoft.com>, 
    Dmitry Torokhov <dmitry.torokhov@gmail.com>, 
    Haiyang Zhang <haiyangz@microsoft.com>, 
    Jason Gerecke <jason.gerecke@wacom.com>, 
    Jiangshan Yi <yijiangshan@kylinos.cn>, Jonathan Cameron <jic23@kernel.org>, 
    linux-hyperv@vger.kernel.org, linux-i2c@vger.kernel.org, 
    linux-iio@vger.kernel.org, linux-input@vger.kernel.org, 
    Lopez Casado <nlopezcasad@logitech.com>, 
    Marcel Holtmann <marcel@holtmann.org>, 
    Michael Bommarito <michael.bommarito@gmail.com>, 
    Michael Haboustak <mike-@cinci.rr.com>, Ping Cheng <ping.cheng@wacom.com>, 
    Rishi Gupta <gupt21@gmail.com>, 
    Roderick Colenbrander <roderick.colenbrander@sony.com>, 
    Srinivas Pandruvada <srinivas.pandruvada@linux.intel.com>, 
    Stefan Achatz <erazor_de@users.sourceforge.net>, 
    Vojtech Pavlik <vojtech@suse.cz>, Wei Liu <wei.liu@kernel.org>, 
    Zhang Lixu <lixu.zhang@intel.com>
Subject: Re: [RESEND v2 00/10] HID: Fix race conditions, UAFs, and bounds
 bugs
In-Reply-To: <20261210201714.3623433-1-lee@kernel.org>
Message-ID: <6no0r010-5794-467p-n4r9-08p1459q8o75@xreary.bet>
References: <20261210201714.3623433-1-lee@kernel.org>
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

On Thu, 10 Dec 2026, Lee Jones wrote:

> These issues were reported by Sashiko.
> 
> Resending v2 after two weeks on the list, rebased cleanly onto
> linux-next with all previously collected Reviewed-by and Tested-by tags
> preserved.

Now in hid.git#for-7.4/upstream-fixes, thanks.

-- 
Jiri Kosina
SUSE Labs

