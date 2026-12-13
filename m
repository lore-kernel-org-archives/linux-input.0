Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.182.14
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797189695;
	b=m8e4Sra8Wdube9R9uJhuiM4UCudclWi9Cf3N76o8YtSdU4ADq+k8PuVZlU167t8Z5mrx
	 JwZ1HKFaV4xr4gfKcY3QNpxxmHx77Kh41+ylGj+XMNhS8xowDCFxAZKhAcPCKUePnqAik
	 To+fq3UMqZpxHdu4uo4qFyhO7doijPYOQYhML5pRxwwqn0W/Sw2FHqkSlfjOI9EwR2dRF
	 5nvmxeIDfuL9iHZY4hy7DU0KvRcsHKTR7Zei6v9IWti+joN+vAFoLzuzoeZL/1b2LLbbX
	 OYg1Tc5wzA5doqgZ/MRhmchPH/r9vQNpTjDsVWIRdZQ4nLiJ37Bs6IwO34JxOQyPVPg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797189695;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:Subject:From:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date:
	 MIME-Version:User-Agent:X-ZohoMailClient;
	bh=+hbK9HVqyEAMak6K56aWFSdM+smJU3JQzpI10siBnUY=;
	b=dI6RfNKgpcdrdkOIulPVetI1zZyzkL01tVEeeUvoRkl8TT0qto9rc/+eFv6Qf0tNEdrG
	 eepX+u6X4Az7Y37bGg+te17596hsKnpIknfSCgVOy2UlglMzvLfbTmTLqGBg2QEZ0q1Gv
	 xE8gnT4ERasi5BIn8LYYHTilVWT8b+es6Y8MsBi2iQHkX9rsu7pK1M7O0mkylHsnyITMP
	 lY46kpu9y+JBcmtec15m8IjQKK0zj7Jttu5U5qWCf977z+EKyBA45ipgBlx0JWTaVTsPt
	 ltx3POA/DwYjN7kZ56Ak4OKZY5RgAQjSCBUAZr9xRU0DgH1EuPKK+bK9dfEDGZ3KS6A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=rong.moe;
	spf=pass smtp.mailfrom=rong.moe;
	dkim=pass header.d=rong.moe header.i=@rong.moe header.a=rsa-sha256 header.s=zmail2048 header.b=XpmzvUNS;
	arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.182.14
Received: from sender5-op-o14.zoho.com (sender5-op-o14.zoho.com [165.173.182.14])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D27CB606A31D;
	Sun, 13 Dec 2026 19:21:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D27CB606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=rong.moe
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=rong.moe
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=rong.moe header.i=@rong.moe header.a=rsa-sha256 header.s=zmail2048 header.b=XpmzvUNS
ARC-Seal: i=1; a=rsa-sha256; t=1797189674; cv=none; 
	d=zohomail.com; s=zohoarc; 
	b=Xga91R+FEK06Z8DO2zN1wf1SFjZrKVAEEE+o/aW2O56Iz+rbEO0qtffC+y+sTixBqz4+AIhG0DOYTdxzSsCpOIOTKzG/xiD3oY9+3lVwdSUTuG4ta7qS+TZYLaMHpB/126NgXM2GQCr1qGG6TndQn052OHfDZXuCJ2A603M3FLQ=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.com; s=zohoarc; 
	t=1797189674; h=Content-Type:Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=+hbK9HVqyEAMak6K56aWFSdM+smJU3JQzpI10siBnUY=; 
	b=TUXsqAufjX216+9fHbaQHBUW1dvM4hy/hn+SSj/AwjG4k76YL+pl7T1u4uQlIYqwBNmMeSgT+7mDATX6xvw+Cw7D0zuk8ofua11kKYqXkv6eOeSYEEpJKHQPqR+t2j8m8kTnHI2hhbvVU2p9tkSMFo8SNzLKCz1gcK7ZWzEyP/0=
ARC-Authentication-Results: i=1; mx.zohomail.com;
	dkim=pass  header.i=rong.moe;
	spf=pass  smtp.mailfrom=i@rong.moe;
	dmarc=pass header.from=<i@rong.moe>
DKIM-Signature: a=rsa-sha256; b=XpmzvUNSdtq9Gf7hpZRTE7MNOUaa9wSp8rE4hS3VL+vmoBqTOPxt4Z/rWMPvkmtwnVUizdIY68ViuK2zLlgfVB9yD/DVqWgBaHvYluD2KTGQJJgQmi6bSJeNRc7ZezrjFHItkDMXv9a/Qt92qSAyXN0Evav7mw8Mh7RnfUZNDrGnonJJ0FLQGoFt2EosdBXhMCM72giLE9uSEW53SkYPkR7xJoucyX6bNIkCRNs+wybbQ9KDOaNKaFrmQ0X7456ysfpKCzG+hguJFQIVbA8a2XLAO6AZhSrj8fHFtBRA7ydJVSCywJ03ihLYCZmgSn2Cya6EWJwoHPHF4hZXHjrFew==; c=relaxed/relaxed; s=zmail2048; d=rong.moe; v=1; bh=+hbK9HVqyEAMak6K56aWFSdM+smJU3JQzpI10siBnUY=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zohomail.com with SMTPS id 1797189672338355.27210996313715;
	Sun, 13 Dec 2026 11:21:12 -0800 (PST)
Message-ID: <071db323b22febc8f47119dca345a8400e1d2ddd.camel@rong.moe>
Subject: Re: On the hid-lamparray design
From: Rong Zhang <i@rong.moe>
To: Cristian Mazzotta <cmmazzo@icloud.com>
Cc: aczubak@google.com, bentiss@kernel.org, dmitry.torokhov@gmail.com, 
	aer@tuxedocomputers.com, jikos@kernel.org, linux-input@vger.kernel.org, 
	linux-kernel@vger.kernel.org, rydberg@bitmath.org, "ciro.pedrini"
	 <ciro.pedrini@gmail.com>
In-Reply-To: <20261213043455.24946-1-cmmazzo@icloud.com>
References: <585f579f-7bd8-455d-a5a0-d0a800ca298a@tuxedocomputers.com>
	 <20261213043455.24946-1-cmmazzo@icloud.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
Date: Mon, 14 Dec 2026 03:20:46 +0800
X-Mailing-List: linux-input@vger.kernel.org
List-Id: <linux-input.vger.kernel.org>
List-Post: <mailto:linux-input@vger.kernel.org>
List-Help: <mailto:linux-input+help@vger.kernel.org>
List-Subscribe: <mailto:linux-input+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-input+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-input+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Evolution 3.62.2-1 
X-ZohoMailClient: External

Hi all,

On Sat, 2026-12-12 at 22:34 -0600, Cristian Mazzotta wrote:
> Hi Rong,
>=20
> In Aaron's series, I initially said I'd look at the concerns regarding
> my work, and I did briefly. However I think I should bring some input
> on your series too.
>=20
> I believe the overall setup with your series is superior, though I'm
> not a maintainer and have very little experience with HID. When looking
> at this however, I don't think this approach for LampArray devices will
> work on all devices. To be specific, if the plugin discovers LampArray
> reports with hid-input, it will fail to find my ENE controller because it
> doesn't have an input application; hidinput_connect() returns at
> IS_INPUT_APPLICATION before report_features() runs, and the plugin never
> sees it.

It's not a big deal, as we can extend IS_INPUT_APPLICATION() ;-)

>=20
> Here's my dmesg log for my ENE controller (on Aaron's v7)
>=20
>     [    5.405682] hid-generic 0018:0CF2:5130.0008: hidraw7: I2C HID v1.0=
0 Device [ENEK5130:00 0CF2:5130] on i2c-ENEK5130:00
>     [    5.410468] hid-generic 0018:0CF2:5130.0008: LampArray device regi=
stered
>=20
> When compared to my keyboard:
>=20
>     [    1.360788] input: ACER Keyboard as /devices/pci0000:00/0000:00:14=
.0/usb3/3-6/3-6:1.0/0003:05AF:767A.0001/input/input3
>     [    1.427518] hid-generic 0003:05AF:767A.0001: input,hiddev96,hidraw=
0: USB HID v1.10 Keyboard [ACER Keyboard] on usb-0000:00:14.0-6/input0
>     [    1.428889] hid-generic 0003:05AF:767A.0001: LampArray device regi=
stered
>=20
> This isn't a one-off case either. I'd assume it'd be the same with
> motherboard RGB headers, I2C controllers, and alike -- the ASUS Prime
> B650-Plus that was reported to work on Aaron's v6 might be affected
> by this too. My ENE controller also has 2 zones on it, which is likely
> similar to many of these affected devices, and I have a local fork of
> Tim's v4 with support for multi-zone devices so I can help add support
> for that.
>=20
> If we build off of this framework, I think we should figure out how the
> plugin should attach to a device with no input applications. I'd be very
> happy to work on it once we decide on the best path, or otherwise test
> if you already have something. I believe this framework would also make
> it natural to add multi-zone support, and maybe other advanced features
> in the future, so I'd be really excited to work on this.

Thanks. Currently I am too busy because Sashiko had pushed me down
several rabbit holes when reviewing my hid-plugin series.

I've rebased my hid-lamparray implementation on top of my hid-plugin v8
series and put it here:
https://github.com/Rongronggg9/linux/commits/b4/hid-lamparray

I haven't seriously tested or polished the code, or extended
IS_INPUT_APPLICATION(). It may or may not work properly.

Thanks,
Rong

>=20
> Best,
> Cristian Mazzotta
