Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.85.9.111
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797263987;
	b=uuZLjWoRZUaXYXZQdTjRjYezLcLTB7ruYCfrbI7b1WlHF3ATHHfISX2sQwWW+5xVbAIA
	 wTBdOM1RBCN311Wfwe7YdR+SkgOmcTwMPLAC/yqI/a8ykyRuwXbsxLwob9ve5wc3UTyGt
	 DV/y+sz4TRSmU/kIoe7kyPWOxt7CMTElLNnxrHyF3i10PgYc2QZ2KepA2rLOhRvUKcuxE
	 KKOek/WfLE+dIPfqYS1Fa19Rv471MtRAqvEKaQJq4d0dL9RhglxrxS6Zquxgdy8P3wsGF
	 ZuAqcI2iRrffCMZHfTFgrdmaf2Wyo0N4ac0yw5pT7foXRplFesSZGFvdWTtU1Ye+rVQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797263987;
	h=DMARC-Filter:Received:Message-ID:Subject:From:To:Cc:Date:In-Reply-To:
	 References:Content-Type:Content-Transfer-Encoding:User-Agent:
	 MIME-Version;
	bh=aUVZ1/sXQG1nQ3SeI20ULNl3fkIlITb/Bj8ZYv2dZFU=;
	b=0CIKFbYiO9JCRdw7fGL4VquRLs027LWzHYSJvKYPZg0g66QJOJIKAlsTlsJtvN8/Knb+
	 baMu1vzvZWmoLwoNMxOITS3CmPNIEdmeb5BFvR4jetAY+rdivj4na2pmMy1F8vamcYupF
	 8NXU5fhwi/gCi0zkNkqht/zYDUPfDRjih6vXBZyzio6Ir4+9+VAEXLPoPAGa17weg0SAw
	 aA47lb1bk8K2uXaWqWfZd8H/WazQYEL3jDWLDt9b7+A+7JboU6JOKXPzE49F+Z4IzvYse
	 dXGUpgBNFQMoAytfC3hUzcZZW+WGDyfegkmCK7m+d0W5X/wL/crSvHHGQarROtf5sxg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=irl.hu;
	spf=pass smtp.mailfrom=irl.hu;
	arc=none smtp.remote-ip=95.85.9.111
Received: from irl.hu (irl.hu [95.85.9.111])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id EFC6C606A339;
	Mon, 14 Dec 2026 15:59:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EFC6C606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=irl.hu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=irl.hu
Received: from [192.168.2.4] (51b68ac1.dsl.pool.telekom.hu [::ffff:81.182.138.193])
  (AUTH: CRAM-MD5 soyer@irl.hu, SSL: TLS1.3,256bits,ECDHE_RSA_AES_256_GCM_SHA384)
  by irl.hu with ESMTPSA
  id 00000000000A00A6.000000006B201270.0001EE14; Mon, 14 Dec 2026 16:59:44 +0100
Message-ID: <885d5c6afe953b565386b08e3c47bf7f33c82295.camel@irl.hu>
Subject: Re: [PATCH v3 RESEND 3/3] arm64: dts: qcom: sm7325-motorola-dubai:
 Add vibrator support
From: Gergo Koteles <soyer@irl.hu>
To: sashiko-reviews@lists.linux.dev
Cc: linux-input@vger.kernel.org, devicetree@vger.kernel.org,
  robh@kernel.org, conor+dt@kernel.org, dmitry.torokhov@gmail.com
Date: Mon, 14 Dec 2026 16:59:39 +0100
In-Reply-To: <sashiko-outbox-268690@kernel.org>
References: <cover.1797256849.git.soyer@irl.hu>
	 <8278b709bd23b2973be7809edbd2d818b3332c79.1797256849.git.soyer@irl.hu>
	 <sashiko-outbox-268690@kernel.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.60.2 (3.60.2-3.fc44) 
X-Mailing-List: linux-input@vger.kernel.org
List-Id: <linux-input.vger.kernel.org>
List-Post: <mailto:linux-input@vger.kernel.org>
List-Help: <mailto:linux-input+help@vger.kernel.org>
List-Subscribe: <mailto:linux-input+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-input+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-input+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

On Mon, 2026-12-14 at 14:25 +0000, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Medium] arm64: dts: qcom: vibrator@58 missing in
>   sm7325-motorola-dubai.dts
> --
>=20
> commit 471d43f278ec114cfdeaa4aef7ef4da698e8de20
> Author: Gergo Koteles <soyer@irl.hu>
>=20
> arm64: dts: qcom: sm7325-motorola-dubai: Add vibrator support
>=20
> This commit adds the awinic,aw86224 vibrator node under i2c4 in
> sm7325-motorola-dubai-common.dtsi to enable haptic playback.
>=20
> > diff --git a/arch/arm64/boot/dts/qcom/sm7325-motorola-dubai-common.dtsi=
 b/arch/arm64/boot/dts/qcom/sm7325-motorola-dubai-common.dtsi
> > index 3860ab8508a09..a90407a404511 100644
> > --- a/arch/arm64/boot/dts/qcom/sm7325-motorola-dubai-common.dtsi
> > +++ b/arch/arm64/boot/dts/qcom/sm7325-motorola-dubai-common.dtsi
> > @@ -721,6 +721,17 @@ fsa4480_sbu_mux: endpoint {
> >  			};
> >  		};
> >  	};
> > +
> > +	vibrator@58 {
> > +		compatible =3D "awinic,aw86224";
> > +		reg =3D <0x58>;
> > +
> > +		interrupts-extended =3D <&tlmm 47 IRQ_TYPE_EDGE_FALLING>;
> > +		reset-gpios =3D <&tlmm 46 GPIO_ACTIVE_LOW>;
> > +
> > +		pinctrl-0 =3D <&aw86224_int_default>, <&aw86224_reset_default>;
> > +		pinctrl-names =3D "default";
> > +	};
>=20
> [Severity: Medium]
> Should vibrator@58 also be added to sm7325-motorola-dubai.dts?
>=20

There is no such file in the QCOM tree anymore.

> sm7325-motorola-dubai.dts does not include sm7325-motorola-dubai-common.d=
tsi,
> even though arch/arm64/boot/dts/qcom/Makefile still builds
> sm7325-motorola-dubai.dtb alongside the csot and tianma variants.
>=20
> It defines its own i2c4 node without vibrator@58, leaving its
> aw86224_reset_default and aw86224_int_default pinctrl states unused and
> systems booting sm7325-motorola-dubai.dtb without haptic playback support=
.
