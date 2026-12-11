Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.180.14
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797005420;
	b=vb3jpIVvkwE0LzTcCwA3LRlSuxKikCVHd0PMudPuNvTfozxtooUnbL7MVFdrMUSqJS8T
	 mInYdAhd00Jwcq8vf9MouZSnHYxG3RD5h2g4sFB/1fxHpUPW7uG15b2qVAPzr+7eyHE7L
	 1okAQlGGNpfPKr1AxYloDP4d+2PjvwGpr6urmWhmaqc2YRD6TBXHGGZltgmG2uEU0Az7p
	 ospD4gsD+J/7wxOBld+rt/jZeDmAptK/s7ZvswuDDlCu1OGrg/tE2Vxri3SZN9hbs1Fq1
	 ue1brdTsvccj1l2ZE62ixsdx9+c+1PbczReEGNdSPntK/KvSsprRJD4ad102W7z0rgQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797005420;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:Subject:From:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date:
	 MIME-Version:User-Agent:X-ZohoMailClient;
	bh=Zn0XJeB6RsmbpXgk1+0KHUarBV2+4nXL0nkoRidkXwE=;
	b=OHl26CvuEfEP1p0V7pfWDDxP3LTmKdzzVXln55uFtSt9vGc9y6BnsAENbsjVKQnxWY+C
	 l6ZzhuNvX5CsQATKPGbnikfxXl1bWobRUB+jCBh0nJiQ23tpEj+XV65s42xPujYz3CoM5
	 7NsnyLAJkGzSKl4bX31rMgblStHFVQfAgnf8usZakXT4fFn2bJbQQBjU6NMYcwjhPkdyg
	 ZqDs2V6HfVH5u4FoOjF3ZAp4fNWntzUTbKGYXvgRoy9PKFBG/PjNkar8hYLDKw+C0AN4l
	 ll1X4hAKj7VPXNtstz02FPTb8K/Sq5k540XrSPWlr43amkDhoCzWatNS8+wWgfhKvgQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=rong.moe;
	spf=pass smtp.mailfrom=rong.moe;
	dkim=pass header.d=rong.moe header.i=@rong.moe header.a=rsa-sha256 header.s=zmail2048 header.b=VC2moQ58;
	arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.180.14
Received: from sender6-op-o14.zoho.com (sender6-op-o14.zoho.com [165.173.180.14])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 76847606A334;
	Fri, 11 Dec 2026 16:10:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 76847606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=rong.moe
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=rong.moe
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=rong.moe header.i=@rong.moe header.a=rsa-sha256 header.s=zmail2048 header.b=VC2moQ58
ARC-Seal: i=1; a=rsa-sha256; t=1797005408; cv=none; 
	d=zohomail.com; s=zohoarc; 
	b=P+w/59MtQc7oi7CT8KcALFgEEifBIwrb/+o6LSYMi30k1IhKg/sGL4zEj+B0PB/JAZN1Rbl5Jy+jZrWhsvKXSTZ+4y54p5A7tNL3mEmub3ihUW5IKvH3vdLWhSybEEBqh7xjZoNxCFuLAaBwOhnlzkai23zqpYrbgr0Zzm4MoIY=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.com; s=zohoarc; 
	t=1797005408; h=Content-Type:Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=Zn0XJeB6RsmbpXgk1+0KHUarBV2+4nXL0nkoRidkXwE=; 
	b=RJ4xA0ep43cDBRakig9lop8RltncMISL7iUpY711Bjv+qiR1nb/vx85/qMkG5wwq/+aJVpOPKXwsvexSzkHQ6UsLk2GDYvR1UuMDBRdhTeiw4sMRPgcO1l5BO2r2WyzMYbEAekkqicpTFHqZ8SWKLcasJiAk1tubyISXz6bR7dQ=
ARC-Authentication-Results: i=1; mx.zohomail.com;
	dkim=pass  header.i=rong.moe;
	spf=pass  smtp.mailfrom=i@rong.moe;
	dmarc=pass header.from=<i@rong.moe>
DKIM-Signature: a=rsa-sha256; b=VC2moQ5884fr2+DI+iwS6c46euQVb1FNUZgsYH/xjtUyfgi0CGowyivo+IZFflFnamF302cAX0Ta3Rtij12/eJ+XwYFrzb3RAUQcjAZbJwNADBFqNewmR6jt1wZmA7xjceNWun+zDvEx2bt0gAvxKxOn9xVCST6uecFB4gx7tU1uNaWSXrD58cMEFzjh+mmlGMtqGbAEsr/yWEV3kJykGRdtu6JABwBth0hxNODVCxqWsZRMMH7llJTyJGpDXZ8GN4y7PLXsKlJBjcMvm1vukYMnNu6cjScaxZE6KqfuDbcEA89YXNeIcxICpcUYp+5AMcs5h26dYKVg8TBxxexPlw==; c=relaxed/relaxed; s=zmail2048; d=rong.moe; v=1; bh=Zn0XJeB6RsmbpXgk1+0KHUarBV2+4nXL0nkoRidkXwE=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zohomail.com with SMTPS id 1797005406237839.7076194261707;
	Fri, 11 Dec 2026 08:10:06 -0800 (PST)
Message-ID: <5e0a9d4aa07680096cc4593a150492f7c79e42dc.camel@rong.moe>
Subject: Re: [PATCH v2 3/6] leds: multicolor: Adopt guard() for mutex
From: Rong Zhang <i@rong.moe>
To: Adrian Ambrozewicz <aambrozewicz@nvidia.com>
Cc: sashiko-reviews@lists.linux.dev, linux-input@vger.kernel.org, 
	linux-leds@vger.kernel.org, dmitry.torokhov@gmail.com, lee@kernel.org, 
	roman.gushchin@linux.dev, sashiko@lists.linux.dev
In-Reply-To: <20261211000300.2073871-3-aambrozewicz@nvidia.com>
References: <20261210-leds-unregister-v2-0-aambrozewicz@nvidia.com>
	 <20261210-leds-unregister-v2-3-aambrozewicz@nvidia.com>
	 <sashiko-outbox-260834@kernel.org>
	 <e24f31f58f16b5a664391af794f604e33856ddf5.camel@rong.moe>
	 <20261211000300.2073871-3-aambrozewicz@nvidia.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
Date: Sat, 12 Dec 2026 00:04:59 +0800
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

On Fri, 2026-12-11 at 01:03 +0100, Adrian Ambrozewicz wrote:
> Hi Rong,
>=20
> On Fri, Dec 11, 2026 at 02:37:31AM +0800, Rong Zhang wrote:
> > Usually cleanness is preferred over backportability, as it's always
> > possible to submit a dedicated backport patch afterward. Thus, I'd
> > suggest adding a v6.5+ version constraint to PATCH 4 with a comment
> > separated by `---' stating that it will be backported to v6.1 in a
> > dedicated patch.
>=20
> Thanks. I don't think a version limit is needed, because the build
> failure Sashiko predicts does not happen: cleanup.h and guard(mutex)
> have been backported to the older stable trees. include/linux/mutex.h
> has DEFINE_GUARD(mutex, ...) at line 228 in v5.10.276 and at line 250
> in v5.15.227 and v6.1.194. With patches 3 and 4 cherry-picked in that
> order, drivers/leds/led-class-multicolor.o builds without warnings on
> all three.

Thanks for the clarification. So LTS kernels seem to have backported the
cleanup helpers. I personally don't use LTS kernels at all so I didn't
verify that myself.

+CC Roman, the Sashiko list

Apparently Sashiko threw false positives on backportability without
correct verification. Perhaps it only checked the commits reachable in
mainline but not the ones in the stable tree?

Thanks,
Rong

>=20
> So I plan to keep patch 3 and both stable tags unchanged in v3.
>=20
> Adrian
