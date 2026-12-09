Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.182.122
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796821981;
	b=X20Mty1Y1aIduYmpG0MS0ZP9xAqVaCxgws1ihtiQ+47XmUiIVq5tU5Lxp/qdFVJSn9ne
	 Jxxwm1zC978O0er/egdEQPIPjMMglx1Cj9ZPygqVLVkIYK1crvAAyOp1ZnqfyByKrNTeP
	 rjMaUF29EQsfw0XTZPlp5+W4x6oTrGBNBz2t/usrdEtGKNO5swS4adc3Tk07b2gqwLLpD
	 FuZ6VthncGIqp6aLYspo6E1bqOSez3jx44eanAiCw9E8+ZoUQC+IeKwnk/7MBSQyCcbhG
	 lv5Fjui+Q6TNeZJloHQXcAUyR/tXhcZIXAxZf+DZGGH/X5CpCb56LByT8Kl/RBWtByA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796821981;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:Subject:From:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date:
	 MIME-Version:User-Agent:X-ZohoMailClient;
	bh=+DUiEiLb0VVc9I/EG8YKeUMujo9H1tMXpft+W3brRqY=;
	b=o44ifbJFd9M62RfDy02yR79DKdkJRTP6JakGGeVQ5p8OHpRRtkg7n3cMtYIjgLBGf0h8
	 WWj+EPNcIm+LQwHLYOWeV42Y/LVFapw2l8fmhz7jWo2jpgb+6jdPuMiMKhSL4vwkQ5b2Y
	 mIPqxe4/dZBfmKTr9DBXyMXmFm011MUMBchtvK2xHXIdIhnGMIYz1gprHIaUNFequQMwz
	 lkbkEQgsKkZcY04fkX4zSyibcrNy+cjXo4Tofs8wTzolaYmk12XFZ0JZ3TipgAiyIETMY
	 /+dLq3R9VzDliUrbyJcjYQw46vrlRcG5w0lgn4nnsos+sVryWdb9BqixDhFt5kmiHaQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=rong.moe;
	spf=pass smtp.mailfrom=rong.moe;
	dkim=pass header.d=rong.moe header.i=@rong.moe header.a=rsa-sha256 header.s=zmail2048 header.b=EduNGaCw;
	arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.182.122
Received: from sender5-pp-g122.zoho.com (sender5-pp-g122.zoho.com [165.173.182.122])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 71C25606A32D;
	Wed,  9 Dec 2026 13:13:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 71C25606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=rong.moe
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=rong.moe
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=rong.moe header.i=@rong.moe header.a=rsa-sha256 header.s=zmail2048 header.b=EduNGaCw
ARC-Seal: i=1; a=rsa-sha256; t=1796821957; cv=none; 
	d=zohomail.com; s=zohoarc; 
	b=cHu4ovRpDsF0fnghRsVq+AmF+YSJVr5MjpbDwCA0IsZ0Kq3HoVF04kd1W/8TJ/qEeGP/Sb2ar2X7sDxSoeMoCK950Ym/7Vi1rBaZME+qtLLcGl2pZBcoAVrxMBf7G/eQ28VzpUBw1T4P4Tl8HP1WmNZvWuZdD8y5Ru2JXf0ASDg=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.com; s=zohoarc; 
	t=1796821957; h=Content-Type:Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=+DUiEiLb0VVc9I/EG8YKeUMujo9H1tMXpft+W3brRqY=; 
	b=VpoUmkXAFpEBIdfuZjVFolQjeV7qUzqG27OGVBMNMw2c4dpSswQwoXJx0gBXaWV1CblpPGJ9KkpPPOyYUKeUxDi8vW/C/MCwf6yH5YkhAhAc7fgS51AJOTxqldss+FIlDFEWP0efYYDZRgohfpfxsW3R6UE/1++WQzkmHiEeiUg=
ARC-Authentication-Results: i=1; mx.zohomail.com;
	dkim=pass  header.i=rong.moe;
	spf=pass  smtp.mailfrom=i@rong.moe;
	dmarc=pass header.from=<i@rong.moe>
DKIM-Signature: a=rsa-sha256; b=EduNGaCwzmpBUloXsvCg4pJ4SbVgvLSCXzXR3WVhFJhnKA+lYiRD3zT/J0pKtXtCXip/dtnS96LaNDmCJTWujvmykKI2+MYRNiiWuKPy2ealkpIGD+aWlSJF1pym2O8xWlQV2WKsFx28ufFhk5oSfZvNFjZk4Fv/+ZjRnm2ePWa6yhL8OH+p+BeV+khRWXwbs+tyZAklgADsVFy/Z4KLqRTVodrZ2+Bash643ewpSsRQgaB+J/Rlhkd7Ynz/DzXbRjJpd7A7q/WoXi7VsfAvq2bou0czMi+IPOZqyMd1j2N+XDDnFv/7dM2NMxOmpjR/xtQmvMF0jL9xaz0aeMS0zA==; c=relaxed/relaxed; s=zmail2048; d=rong.moe; v=1; bh=+DUiEiLb0VVc9I/EG8YKeUMujo9H1tMXpft+W3brRqY=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zohomail.com with SMTPS id 1796821952677788.7213417144138;
	Wed, 9 Dec 2026 05:12:32 -0800 (PST)
Message-ID: <2284caa5e5ac7b6a6365a39ec176615e03528d42.camel@rong.moe>
Subject: Re: [PATCH 2/3] leds: multicolor: Refuse multi_intensity writes
 while sysfs is disabled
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
In-Reply-To: <20261209115344.454496-2-aambrozewicz@nvidia.com>
References: <20260709101210.104975-1-david.lee@trailofbits.com>
	 <20260709103011.60FE51F000E9@smtp.kernel.org>
	 <20260723112813.GA3363113@google.com>
	 <20261207-leds-unregister-v1-0-aambrozewicz@nvidia.com>
	 <20261207-leds-unregister-v1-2-aambrozewicz@nvidia.com>
	 <9657f122c07b9a933632d2447112b9c5707a79ff.camel@rong.moe>
	 <20261207210156.3639516-6-aambrozewicz@nvidia.com>
	 <a4da758e6ede676db923e426cd8508614a751cd7.camel@rong.moe>
	 <20261208172701.523788-2-aambrozewicz@nvidia.com>
	 <875145c3aafc573cffe893080fca59de7b65e804.camel@rong.moe>
	 <20261208203832.1813551-2-aambrozewicz@nvidia.com>
	 <20261209115344.454496-2-aambrozewicz@nvidia.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
Date: Wed, 09 Dec 2026 21:07:28 +0800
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

On Wed, 2026-12-09 at 12:53 +0100, Adrian Ambrozewicz wrote:
> Hi Rong,
>=20
> Two points on your "leds: multicolor: Update brightness when reading
> multi_intensity" before I send v2. Neither is new: brightness_show()
> already calls led_update_brightness(), so both can happen today through
> a brightness read; your patch adds a second way in. Both are from
> reading the code, not reproduced.

Thanks for pointing these out. My two cents:

>=20
> 1. With a blocking setter and a getter (the G13 in hid-lg-g15), a read
>    while a brightness write is queued stores the old level in
>    led_cdev->brightness, and the next multi_intensity write applies it.

This is not an issue. Writing to multi_intensity always reapplies the
latest led_cdev->brightness. It doesn't care where the latest value comes
from. A led_update_brightness() beforehand (no matter through
brightness_show() or multi_intensity_show()) does not violate the
definition of "latest".

OTOH many drivers have been overriding led_cdev->brightness on event to
provide the latest value, due to their legacy design...

>=20
> 2. silicom-platform's getter writes subled_info[].brightness, which its
>    setter uses as scratch. A read during a set can change what the
>    setter writes,=C2=A0
>=20

My patch protects multi_intensity_show() with led_cdev->led_access,
doesn't it? brightness_show() is also protected due to a patch of mine a
few cycles ago.

> including the final off in led_classdev_unregister().

If you are concerning about this, you can also harden the LED core in a
follow-up series after this one.

>=20
> I plan to keep your patch in v2 as is,=C2=A0
>=20

Please go on.

Thanks,
Rong

> unless you would rather change
> it or leave it for later.
>=20
> Adrian
