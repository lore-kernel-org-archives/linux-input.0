Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.182.108
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796733301;
	b=T1H/MUYDBdnG0Clxc12nTMIdeiEGIXeTerCvTGpUVe9vsBU6DK28FZKPlno6iSSZWz4Y
	 l2dUICMYVYKsn9yOFIgh0wF6bnW+pTvCa/790ggsr470dOkx2HtQJWP6Bnu9+LoeMTVBZ
	 kFGvC3HdaR/kZszttwNjqWmsLJP7WOAzDGfPNJpVljz509y2dEsk9/BudxWDtnIHn17Im
	 iMCk87WZShZUrnrGa+lUYNUYVNyybZnQz25ZzrBSBJH43gsDB1OGh61kUS9CNBqG5iCXd
	 0a3DT8ApjM7jBK1fNL1wDW/fJo2NGuI+KXo1nYx1X6wEFrV1esh+Cnkkrp2zD67Wgaw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796733301;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:Subject:From:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date:
	 MIME-Version:User-Agent:X-ZohoMailClient;
	bh=XcaspJ7HcB8cNPxFAqf6BaXUkxa8sK8fLwnJItElXM0=;
	b=mnmnzjHZtikZuAExyp/usjYhbdBlsRquGblfqwze1+kjA1ytEGbewSrTGLPXS2YRiVyW
	 KYCXLV2/KY38lLbBeo7sWYWCqRgghAgqotDnYc8Jk+idgBBfyT/lwSEhY7Avs0aie6txI
	 YqGSqlBz4XrGOkBtpgp+sBNjR437AjNA3/lMZGFmdG55bwUY//f3+L9I9dnavFfTA0S2s
	 eTwFCG4AE2jjv7ry/HE1ZVarcLXL76iXzrw+D/oABaEIpKSuaK4/qSgyvX51IKK5RQlcz
	 9TPyYJsLUtZLfzSpnbtS3ae0O5vMTYJNuYSnEI5vcZFSfzHFe6rRSASXBZkbP65kwxw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=rong.moe;
	spf=pass smtp.mailfrom=rong.moe;
	dkim=pass header.d=rong.moe header.i=@rong.moe header.a=rsa-sha256 header.s=zmail2048 header.b=hltXYlH2;
	arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.182.108
Received: from sender5-pp-e108.zoho.com (sender5-pp-e108.zoho.com [165.173.182.108])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4A5D3606A31D;
	Tue,  8 Dec 2026 12:35:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4A5D3606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=rong.moe
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=rong.moe
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=rong.moe header.i=@rong.moe header.a=rsa-sha256 header.s=zmail2048 header.b=hltXYlH2
ARC-Seal: i=1; a=rsa-sha256; t=1796733274; cv=none; 
	d=zohomail.com; s=zohoarc; 
	b=aEsSmpmwgI/9RVDnXQvh6iBJnHtQBtkG7JpbOumy84Kl91HV7tQBLdKuBKJTPsnxGOWH2eAOM8JQjI6DudyxwUVZ25GQhfOTqaJT7qvUeI887TFkVS6hEedxBdPEMbBYMF03s9RctDiPb1Z/ebxanaAQ7qheKRjofCfYpQzK9N0=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.com; s=zohoarc; 
	t=1796733274; h=Content-Type:Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=XcaspJ7HcB8cNPxFAqf6BaXUkxa8sK8fLwnJItElXM0=; 
	b=B8SGTmJIc1a5A9g7+5GmMyDjVhYuFF5sKxxs8qB/mKZPUooIWRWQCKZSYS5Ds6eTdiI4CJyeHT0By9gKRYLqD6XuXjpYsKo9LWQXxqdRbww9v/9uA3ncLiZ760nb8Tu20Fc+5XvV0+UF2LCG+EIylzwlPNf0R5DssePUiZN/aKk=
ARC-Authentication-Results: i=1; mx.zohomail.com;
	dkim=pass  header.i=rong.moe;
	spf=pass  smtp.mailfrom=i@rong.moe;
	dmarc=pass header.from=<i@rong.moe>
DKIM-Signature: a=rsa-sha256; b=hltXYlH2FIj1bPsJ8m4wdpOj7BxXtBSRh8tghOBwE80WJO1frhgmI5FLJ6Yvy9syyGC/8mXaY9TBLygkZTEPSqtx73/ozf7Fr+k+QFzqvPa0ZJNdskXdp5w9OokbLfWkP5Bh9ogTjbNBVXqtDJjuDz1J1qrGnL+KSsen0wqqEF4pZ2mGOaGEeozm2S7YBkKtawBCdbycRap5m+STPaR5wiCt8DUUq5wCJCIUzVrGUo2+rvvELtHB3ToCwdSOJvX/3qDLMLSQo1ANpY9eBFZvLQ3rqDg7xLiqKvEj/TXNzENjA1GVBBZSppJ/jhmi43SeLH69QEaVxxwHbCLgzrU5Cw==; c=relaxed/relaxed; s=zmail2048; d=rong.moe; v=1; bh=XcaspJ7HcB8cNPxFAqf6BaXUkxa8sK8fLwnJItElXM0=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zohomail.com with SMTPS id 1796733270301949.4065543440232;
	Tue, 8 Dec 2026 04:34:30 -0800 (PST)
Message-ID: <9e65ca930ddd5dc77c8985ff2dfb98872aa74ad5.camel@rong.moe>
Subject: Re: [PATCH 3/3] leds: trigger: Do not attach a trigger to an LED
 being unregistered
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
In-Reply-To: <20261207210156.3639516-7-aambrozewicz@nvidia.com>
References: <20260709101210.104975-1-david.lee@trailofbits.com>
	 <20260709103011.60FE51F000E9@smtp.kernel.org>
	 <20260723112813.GA3363113@google.com>
	 <20261207-leds-unregister-v1-0-aambrozewicz@nvidia.com>
	 <20261207-leds-unregister-v1-3-aambrozewicz@nvidia.com>
	 <c6febb5ce7d0f6d805ede1d793e4a6e6abe2e629.camel@rong.moe>
	 <20261207210156.3639516-7-aambrozewicz@nvidia.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
Date: Tue, 08 Dec 2026 20:28:51 +0800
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
> On Tue, Dec 08, 2026 at 12:28:21AM +0800, Rong Zhang wrote:
> > Now that PATCH 1 has protected led_cdev->flags, this should be fine as
> > long as `led_cdev->flags &=3D ~LED_INIT_DEFAULT_TRIGGER' is dropped.
>=20
> Agreed, thanks. For v2 I plan to drop the clear and, as Sashiko
> suggested, check LED_UNREGISTERING in led_match_default_trigger(),
> under trigger_lock, so that the bit is not set for such an LED in the
> first place.
>=20
> > I'd also suggest that, if you are interested in doing so, you can conve=
rt
> > all RMW operations into test_and_{set,clear}_bit() or similar atomic
> > operations (in a later revision or a follow-up series), so that we can
> > get rid of the RMW nightmare.
>=20
> I can look at converting the flags updates to atomic bitops as a
> separate series after this one, though that would not replace the locks
> these patches rely on.

The conversion wouldn't replace proper serialization, but it will make
things built around led_cdev->flags more robust. As far as I can recall,
there are still some runtime (probe-time ones are fine) RMW operations
without serialization, so a follow-up series to address them is
beneficial.=20

Thanks,
Rong

> Adrian
