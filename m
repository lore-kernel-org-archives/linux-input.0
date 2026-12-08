Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.180.12
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796733092;
	b=E2PZtrkMSJKdcptT+tfywXCZNJx1QdFZ3kgDgKdOwar6k3Rl7l85nTmhXVmkCXZnc15X
	 seh3PuYeCUsIkg53x7EcS87bSTDc7Htt68CM+knQNSlZQ56u4wSKzmFfwu+Io5njE23LO
	 TctzqyNKPc3cOovFL2SpSHt0LefsU+hwUVYQoQVK4nOX7EeQRqi4yupPLiyVahPsTRE5W
	 GzcqFlHduS2eZWj16dT1ZL6sDJHVDa8+2p+ulCypt2NjcGkU3spabEe2oWbl+MZTQKmnB
	 cufUzGJu/gW0SalWFUeiQY127IhF0H5xyFyGJCGysBvovtTabB41bBFq9zGuxoWZtjw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796733092;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:Subject:From:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date:
	 MIME-Version:User-Agent:X-ZohoMailClient;
	bh=oWZEQ3jYFDdFQpOOh16Kk+KSUZMAy3/rYUC/8yk5Nlg=;
	b=hREm7lWEwMBfuvgL+pbU8+uzE2Tc3BR6okrAKX1H+A7Fr0lfXNehPyki8crQT3t2F29V
	 8gTi3LVifOiW8cVFvYes8eLf3AYeq8kC50P0Eep38s/01yqb+QQVs6T9cjFDOdz25oNo3
	 XuF/cjF/mThrTCPch1aw4Rl6s+g0YlexlTFAeieItDGaJ+k8/3OOBNpJ31Z3yIv/tfqjv
	 hnDTJ8v5q2ajxsdVvXX1p3B3arNaz6CjSHcagecOJylwRa4G/bA2dSVoRyi4V2ndQFs+f
	 mxdx9S8lYJ3XnGZVI4zCgKsme9OTpnKk+2VkMsMqTqUFyDq7Fp1PiOJu7AZbd7zpt8g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=rong.moe;
	spf=pass smtp.mailfrom=rong.moe;
	dkim=pass header.d=rong.moe header.i=@rong.moe header.a=rsa-sha256 header.s=zmail2048 header.b=GSyDvCEN;
	arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.180.12
Received: from sender6-op-o12.zoho.com (sender6-op-o12.zoho.com [165.173.180.12])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EAA6B606A31D;
	Tue,  8 Dec 2026 12:31:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EAA6B606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=rong.moe
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=rong.moe
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=rong.moe header.i=@rong.moe header.a=rsa-sha256 header.s=zmail2048 header.b=GSyDvCEN
ARC-Seal: i=1; a=rsa-sha256; t=1796733064; cv=none; 
	d=zohomail.com; s=zohoarc; 
	b=SzM8+gQmHQtwraIKgfsMCF7123UU/nXMzO/Nfb+72yo33h50kkk/2fpW9Yx4IBq5ewYWjRiIcyHaPn3vPSSC2uFthww+15U8QAkMRjY/3kPec4ufijHX12lIXv2vcyGqyN7gYk+JV8nfaNGOTSveLBf5ZihnG1ak1aNY2IKb/yk=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.com; s=zohoarc; 
	t=1796733064; h=Content-Type:Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=oWZEQ3jYFDdFQpOOh16Kk+KSUZMAy3/rYUC/8yk5Nlg=; 
	b=mCMRLSPk5xcFGMcZXC2D7E7p8Se3BlVrscDsCMJIsFGOVD6MVzfHD/gY9U5BQkvtdT1a7Ir6fgOYPpvjgbepguEVWOSLcwR7ujdqmmefB3KHymug6s3SOXhO1MYELsqiU1FaT6YWuc/e8wwsywPj4Vn5RT9pxF+9aiqs3NjgepA=
ARC-Authentication-Results: i=1; mx.zohomail.com;
	dkim=pass  header.i=rong.moe;
	spf=pass  smtp.mailfrom=i@rong.moe;
	dmarc=pass header.from=<i@rong.moe>
DKIM-Signature: a=rsa-sha256; b=GSyDvCENclOMyPBk/hc0rBcaN/X1+TVZC09OCGJAqe58tuhdwCuxJIo1lN+3oQfSA5wlHjxrMWuhOyBfyc3vQDfZO3bKr/N6ENUiI3RUqByzDk/kJovQfpG6mQn/3CgVGZo43AsDMFLEBgEC5wndBkgBcJsMcIoMfd7V5HyTdrABd4RO6wJ8dbu1ziJrADaRR1X9649FB6LjPdYGH6YKs1xEG/+oQreM1IFCtw6boPRqtNC4vsFGQSmbiWgyt5Zwq24Rsw1Sj3oL3ELLosRrEIOUBsdYNS82H/qEX8lrlY103qtAa9TMNk6YtnlaY8hrteovZIRLjAkRaryGaCkWMQ==; c=relaxed/relaxed; s=zmail2048; d=rong.moe; v=1; bh=oWZEQ3jYFDdFQpOOh16Kk+KSUZMAy3/rYUC/8yk5Nlg=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zohomail.com with SMTPS id 179673306070643.15377352535779;
	Tue, 8 Dec 2026 04:31:00 -0800 (PST)
Message-ID: <5b83cbc277691ce9c317caa25f9d0d9c46135b89.camel@rong.moe>
Subject: Re: [PATCH 1/3] leds: class: Refuse sysfs writes once
 unregistration has started
From: Rong Zhang <i@rong.moe>
To: Adrian Ambrozewicz <aambrozewicz@nvidia.com>
Cc: Lee Jones <lee@kernel.org>, Pavel Machek <pavel@kernel.org>, Griffin
 Kroah-Hartman <griffin@kroah.com>, Hans de Goede <hansg@kernel.org>, Jiri
 Kosina <jikos@kernel.org>,  Benjamin Tissoires	 <bentiss@kernel.org>,
 Corentin Chary <corentin.chary@gmail.com>, "Luke D. Jones"
 <luke@ljones.dev>, Denis Benato <denis.benato@linux.dev>, Ilpo
 =?ISO-8859-1?Q?J=E4rvinen?= <ilpo.jarvinen@linux.intel.com>, David Lee
 <david.lee@trailofbits.com>, James Ye <jye836@gmail.com>, Armin Wolf	
 <W_Armin@gmx.de>, Dominik 'Disconnect3d' Czarnota	
 <dominik.czarnota@trailofbits.com>, linux-input@vger.kernel.org, 
	platform-driver-x86@vger.kernel.org, linux-leds@vger.kernel.org, 
	sashiko-reviews@lists.linux.dev, linux-kernel@vger.kernel.org, 
	stable@vger.kernel.org
In-Reply-To: <20261207210156.3639516-5-aambrozewicz@nvidia.com>
References: <20260709101210.104975-1-david.lee@trailofbits.com>
	 <20260709103011.60FE51F000E9@smtp.kernel.org>
	 <20260723112813.GA3363113@google.com>
	 <20261207-leds-unregister-v1-0-aambrozewicz@nvidia.com>
	 <20261207-leds-unregister-v1-1-aambrozewicz@nvidia.com>
	 <fe88a6272ccc455e74f957fda74ba1e0fcaf70f3.camel@rong.moe>
	 <20261207210156.3639516-5-aambrozewicz@nvidia.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
Date: Tue, 08 Dec 2026 20:25:50 +0800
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

Hi Adrian,

On Mon, 2026-12-07 at 22:01 +0100, Adrian Ambrozewicz wrote:
> Hi Rong,
>=20
> On Tue, Dec 08, 2026 at 12:20:49AM +0800, Rong Zhang wrote:
> > This can be simplified with scoped_guard(), i.e.,
> >=20
> > =09scoped_guard(mutex, &led_cdev->led_access) {
> > #ifdef CONFIG_LEDS_TRIGGERS
> > =09=09scoped_guard(rwsem_write, &led_cdev->trigger_lock)
> > #endif
> > =09=09=09led_cdev->flags |=3D LED_UNREGISTERING;
> > =09}
>=20
> Thanks, that is much shorter. For v2 I plan to use a close variant:
>=20
> =09scoped_guard(mutex, &led_cdev->led_access) {
> #ifdef CONFIG_LEDS_TRIGGERS
> =09=09guard(rwsem_write)(&led_cdev->trigger_lock);
> #endif
> =09=09led_cdev->flags |=3D LED_UNREGISTERING;
> =09}
>=20
> so that the #ifdef wraps a whole statement rather than the head of one,
> as the scoped_guard() calls under an #ifdef elsewhere in the tree do
> (e.g. sound/core/ump.c).

Yeah, your variant is indeed neater than mine.

With this:

   Reviewed-by: Rong Zhang <i@rong.moe>

Thanks,
Rong

>=20
> Adrian
