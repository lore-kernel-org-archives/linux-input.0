Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=80.241.56.152
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796235316;
	b=4CfGlAEWuXmRALdc1ElPfjJacWmmt+A3KCtb5hfLK1HZH3bCRN2v71PZ6VLZ87XOFcjU
	 DYrvTzluhuDSE/AMmsSZYtm/enYkRtHXipu/13wwokS+WRUk74toKCHY9Mv6mNFCfoYSf
	 yfAqtz0A3FrhGGKadtOSB368UT0MXMzZmOt+U0DWhELeCq9/TTR4GgTxhcEjUrV7BpUBu
	 voulX0jG8qmVM7N2z0EMTTB/lPlCGlJD8HEIuVquymY/9r4+2Si23rf4FSSPB4p6l2LwO
	 x3/5pX2SQIuj1no/LuwzZajb7K+34xyyRGzXnO+81CBwrei1USFgf6BjXoBBBcYJkqg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796235316;
	h=DMARC-Filter:Received:DKIM-Signature:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:Autocrypt:
	 In-Reply-To:Content-Type:X-Rspamd-Queue-Id;
	bh=0HxPc4txRqAW7j02YcSvtUob5wxlh7iSVSy9U79w3CY=;
	b=EsPsVKe7DEg9HbQWkUZAKHs0GVa+DZMjJezkI+A9IIoo7c4Abd2YCIs5tCYKXOTROoN0
	 v0VbVovKypcCub9IMBXPbfI4DWJrJawcS50mvw0H62v95H8//U3+WqofdsbeDs5gL9h3/
	 eI1QIUbVNLfvnX+bytdUZaUkDVLJTYY5xp0uJ6w4YIXBKI9w/dRuwQgS9XKQf0yJiiz6S
	 mPoqyruGegXEmIMKyi5EdzrkqmTk+1m0h0bzcbXA590KTrJon9VC/e0OxDLix2Idm6kLB
	 gvOxBoxDXEDOEeGxOEzs8EILpTL1Mb2IY6pgJH0wP9aORe4OCnPWus3L8t8a5MiuRIg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=timmermann.space;
	spf=pass smtp.mailfrom=timmermann.space;
	dkim=pass header.d=timmermann.space header.i=@timmermann.space header.a=rsa-sha256 header.s=MBO0001 header.b=dVf8BusV;
	arc=none smtp.remote-ip=80.241.56.152
Received: from mout-p-102.mailbox.org (mout-p-102.mailbox.org [80.241.56.152])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B6852606A32F;
	Wed,  2 Dec 2026 18:15:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B6852606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=timmermann.space
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=timmermann.space
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=timmermann.space header.i=@timmermann.space header.a=rsa-sha256 header.s=MBO0001 header.b=dVf8BusV
Received: from smtp102.mailbox.org (smtp102.mailbox.org [IPv6:2001:67c:2050:b231:465::102])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by mout-p-102.mailbox.org (Postfix) with ESMTPS id 4jfmBc3DBpzKqc1;
	Wed, 02 Dec 2026 19:15:04 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=timmermann.space;
	s=MBO0001; t=1796235304;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references:autocrypt:autocrypt;
	bh=0HxPc4txRqAW7j02YcSvtUob5wxlh7iSVSy9U79w3CY=;
	b=dVf8BusVsLKqzYVEa/j2miV6MpiQzlgjdi+hzcQzEfKjLjMmMn8rycopM5BbAyn2Ud3twA
	27V0BEHx33olYhtk8g5UIl6hGcv/lZl4V6d5+UUSjS5ZyW/TGnb89ObIjD2wh2lcsaAzP2
	3cAzI64V6QLPXXRLMYeWgPQVAHuG0JsHQ7vyB76JQ6nBtfPw88tgk2tQBGtgR6m+RweZ84
	A8rOPMDMr5Emus2ooreq8tX4BtNYJllhmJgGX8oFQenKcV7ckyWyYL86IeUWgaxEMn6tOp
	2wY9vxUiQGb5KbqOEo762RCvXbV5XM0mNtbhbW6EagOWHAEE9K0W5nXzO2rpKw==
Authentication-Results: outgoing_mbo_mout;
	dkim=none;
	spf=pass (outgoing_mbo_mout: domain of lukas@timmermann.space designates 2001:67c:2050:b231:465::102 as permitted sender) smtp.mailfrom=lukas@timmermann.space
Message-ID: <65f2dbe8-b582-4e84-bced-7fe02bb56938@timmermann.space>
Date: Wed, 2 Dec 2026 19:15:02 +0100
X-Mailing-List: linux-input@vger.kernel.org
List-Id: <linux-input.vger.kernel.org>
List-Post: <mailto:linux-input@vger.kernel.org>
List-Help: <mailto:linux-input+help@vger.kernel.org>
List-Subscribe: <mailto:linux-input+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-input+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-input+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 2/7] Input: s6sy761 - split into core and I2C modules
To: =?UTF-8?Q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>,
 Lukas Timmermann <foss@timmermann.space>
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, Andi Shyti <andi.shyti@kernel.org>,
 Peter Griffin <peter.griffin@linaro.org>,
 Tudor Ambarus <tudor.ambarus@linaro.org>,
 Alim Akhtar <alim.akhtar@samsung.com>, linux-input@vger.kernel.org,
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, linux-samsung-soc@vger.kernel.org,
 Dmitry Torokhov <dmitry.torokhov@gmail.com>
References: <20261128-lat3st-google-raven-touch-upstream-v2-0-1be5c1029087@timmermann.space>
 <20261128-lat3st-google-raven-touch-upstream-v2-2-1be5c1029087@timmermann.space>
 <awz3XATT4k0l4T0Z@google.com>
 <ff91db46fb6a98d3f600f1e7553d544416318554.camel@linaro.org>
Content-Language: en-US, de-DE
From: Lukas Timmermann <lukas@timmermann.space>
Autocrypt: addr=lukas@timmermann.space; keydata=
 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
In-Reply-To: <ff91db46fb6a98d3f600f1e7553d544416318554.camel@linaro.org>
Content-Type: multipart/signed; micalg=pgp-sha256;
 protocol="application/pgp-signature";
 boundary="------------RL0z7beyPpf2BwCx0UY3xuN1"
X-Rspamd-Queue-Id: 4jfmBc3DBpzKqc1

This is an OpenPGP/MIME signed message (RFC 4880 and 3156)
--------------RL0z7beyPpf2BwCx0UY3xuN1
Content-Type: multipart/mixed; boundary="------------IVJyDSQIX1W0kobFH0T4195l";
 protected-headers="v1"; hp="clear"
Message-ID: <65f2dbe8-b582-4e84-bced-7fe02bb56938@timmermann.space>
Date: Wed, 2 Dec 2026 19:15:02 +0100
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 2/7] Input: s6sy761 - split into core and I2C modules
To: =?UTF-8?Q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>,
 Lukas Timmermann <foss@timmermann.space>
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, Andi Shyti <andi.shyti@kernel.org>,
 Peter Griffin <peter.griffin@linaro.org>,
 Tudor Ambarus <tudor.ambarus@linaro.org>,
 Alim Akhtar <alim.akhtar@samsung.com>, linux-input@vger.kernel.org,
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, linux-samsung-soc@vger.kernel.org,
 Dmitry Torokhov <dmitry.torokhov@gmail.com>
References: <20261128-lat3st-google-raven-touch-upstream-v2-0-1be5c1029087@timmermann.space>
 <20261128-lat3st-google-raven-touch-upstream-v2-2-1be5c1029087@timmermann.space>
 <awz3XATT4k0l4T0Z@google.com>
 <ff91db46fb6a98d3f600f1e7553d544416318554.camel@linaro.org>
Content-Language: en-US, de-DE
From: Lukas Timmermann <lukas@timmermann.space>
Autocrypt: addr=lukas@timmermann.space; keydata=
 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
In-Reply-To: <ff91db46fb6a98d3f600f1e7553d544416318554.camel@linaro.org>

--------------IVJyDSQIX1W0kobFH0T4195l
Content-Type: multipart/mixed; boundary="------------UJaIq0RlsNN9lrWpcd42J0da"

--------------UJaIq0RlsNN9lrWpcd42J0da
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: base64

SGkgQW5kcsOpLA0KDQp0aGFuayB5b3UgZm9yIHRoZSBraW5kIHdvcmRzLiBJIGxvdmUgdG8g
aGVscCBvdXQgaWYgcG9zc2libGUuDQoNCkFtIDMwLjExLjI2IHVtIDEwOjU3IHNjaHJpZWIg
QW5kcsOpIERyYXN6aWs6DQoNCj4+IFdvdWxkIHRoZSBkcml2ZXIgYmVuZWZpdCBmcm9tIHVz
aW5nIHJlZ21hcCBpbnN0ZWFkIG9mDQo+PiBoYW5kLXJvbGxlZCB0cmFuc3BvcnQgYWNjZXNz
b3JzPw0KPiANCj4gRm9yIGFuIGV4YW1wbGUgKHRoZXJlIGFyZSBvdGhlcnMgb2YgY291cnNl
KSwgY29tbWl0cyA1MzM4NzA5MDg5YjcgNjgwZWY1NzkxNWRiDQo+IGRpZCBhIHNpbWlsYXIg
c3BsaXQgaW50byB0cmFuc3BvcnQgYW5kIGNvbW1vbiBjb2RlLg0KDQpJIGxvb2tlZCBhdCBi
b3RoIG9mIHlvdXIgY29tbWl0cy4NCg0KQXQgZmlyc3QsIEkgdHJpZWQgdG8gZG8gdGhpcyBw
YXRjaCB3aXRoIHJlZ21hcCBhcyBJIHRob3VnaHQgaXQgd291bGQgYmUgDQpjbGVhbmVyLiBC
dXQgdGhlIHRvdWNoc2NyZWVuIGlzbid0IHJlYWxseSByZWdpc3RlciBiYXNlZCBidXQgd29y
a3Mgb24gDQpzaW5nbGUgY29tbWFuZHMuIEFzIGZhciBhcyBJIHVuZGVyc3Rvb2QgaXQsIHJl
Z21hcCBoYXMgZmVhdHVyZXMgbGlrZSANCmNhY2hpbmcsIGJpdHdpc2Ugb3BlcmF0aW9ucyBh
bmQgaGFuZGxlcyBJUlFzIGluIGNvbmp1bmN0aW9uIHdpdGggDQpyZWdpc3RlcnMuIFNvIG9u
IHNlY29uZCB0aG91Z2h0IEkga2VwdCB0aGUgdHJhbnNwb3J0IGNvZGUgYW5kIGp1c3QgZGlk
IA0KdGhlIHNwbGl0Lg0KDQpCdXQgSSBoYXZlIHRvIHNheSBJJ20gc3RpbGwgbGVhcm5pbmcg
d2hlbiBpdCBjb21lcyB0byBrZXJuZWwgDQpkZXZlbG9wbWVudCwgc28gYW55IGFkdmljZSBp
cyBhbHdheXMgd2VsY29tZS4gOi0pDQoNCkdyZWV0aW5ncw0KTHVrYXMNCg0KPiANCj4gQ2hl
ZXJzLA0KPiBBbmRyZScNCg0K
--------------UJaIq0RlsNN9lrWpcd42J0da
Content-Type: application/pgp-keys; name="OpenPGP_0xAB171A08F05A61B1.asc"
Content-Disposition: attachment; filename="OpenPGP_0xAB171A08F05A61B1.asc"
Content-Description: OpenPGP public key
Content-Transfer-Encoding: quoted-printable

-----BEGIN PGP PUBLIC KEY BLOCK-----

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
Vi1nhdnKTNbdeJ4MixP+qkdt8602ScE93g=3D=3D
=3DiJZN
-----END PGP PUBLIC KEY BLOCK-----

--------------UJaIq0RlsNN9lrWpcd42J0da--

--------------IVJyDSQIX1W0kobFH0T4195l--

--------------RL0z7beyPpf2BwCx0UY3xuN1
Content-Type: application/pgp-signature; name="OpenPGP_signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="OpenPGP_signature.asc"

-----BEGIN PGP SIGNATURE-----

wsF5BAABCAAjFiEEFVSYHcM0zrRCIAfwqxcaCPBaYbEFAmsQYCYFAwAAAAAACgkQqxcaCPBaYbFi
0w/8CCfWAKFameZ1WXd2ZVk1VLKazPIkXHFnFhrzgtiytsnqo9pkNahN8V46MB95okqub6FkmUtK
YdxlO/jCIA1rcOgPYReTPoBpbj8c8vZN4i3amEJEnT/bs1rQ1F4BaPHCte8FJOoK/06Ta9iImI3L
XlddiWqzGPsOLoNeOWJMzscSJGXQCP3BBoi3cvsZniibJEgjJhwC6hp6h3vNLyWDL271FJkY1PTx
FLEvNhT01nhTRr4eJQ/ZI25v/g2ryU8DW/ftV3tOxbyBsK2j+U5emaJROuVrJccAa3KCZPli+Cjy
dKtDwXL/lAGseezur/AvUu4veAVKZ70q4KoTPk6zda+OtBu3ng6eTNHyCywJyMs/BFZ9twVCuHEt
P61rdK2FGZ4LyXc2e4rH105FOhe1QK6e3xg2BqfrFAp9PIe7efsXZfc+w1oWTyrqLvSMtDxcXMqJ
1Q2vFnYX8F/4Epv6DbSpGllobBwvfVZjyligcNFki36Zd8V3ugJc1DTYXW6UsUJ5u5fu7HKTkE8D
+87q3TVdlytbmX6tMeZIdxeIbevejCdvYJlABrww7/lyDGjjRv56ZprZJotd+eQe2xXVG8RcUyrM
3qwDqsYWJudo+qBtsJPz8dkVRCKPHE/c5KthPjXZj5Sd1n0dkvkLEKL1enbRQUVUdWI0CDnjNJAA
wVo=
=DV0d
-----END PGP SIGNATURE-----

--------------RL0z7beyPpf2BwCx0UY3xuN1--
