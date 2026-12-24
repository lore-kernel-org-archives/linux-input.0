Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=57.103.78.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798147027;
	b=4hvipdLJju+r8moqdwJBYhDtHVFzb9FDg92EycXtQnG8KewIO4rosP/OQT3pRSfLKkcL
	 CfBdsxKy6sd35XwDPEv8CiziApR1PWFU11Ro/WuVFheyWqSOUgA0aJiRJkQboE6OJBMPv
	 +1ufqieoVpJaGcVBbIKZN8NqHKqlgXT10Q/DoWoKWQYSmQHPuj6gyYOPkP7M5dLc6hrO9
	 Mgxzdq8KcUA+4xlXkqfkDEdl2pyq8q+rYiNRbdlNViD/xjt+29MNwRoD8ReIfaywXpmLy
	 6RlummeWKsW0JasV1XvGFkusfeEHl5Lz6o67zFH6aiMcp6tvd+uJpAEnEw95fCk7hrg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798147027;
	h=DMARC-Filter:Received:X-ICL-RepId:Dkim-Signature:
	 mail-alias-created-date:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:From:To:Cc:References:Content-Language:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Authority-Info-Out:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:X-JNJ;
	bh=FGnlAdC6uznceIe2wV5g8tFon87YrHvkfmKLtDiiLrc=;
	b=wMCyTpr3oOzlbbPZiapaFoNHbacQNwp97zZZIthi/SJEYazZYUSb/K8WzrFnX9ZCtUyh
	 h0wz4xr3UEm20rfElMZq4wnKFDiiECjJq1uj7vyiBpcBjnMuNke0KCyjyy0PYJq0oB5Pq
	 mAMkJ+mrPoN+g9VfM01ayW0CeUUWWpICvPxaV3sE5VIBYX6ZFIAcI3i3rbpT0zEF5uC14
	 RSTfUodGL2EODIulOsM2QODX+iy7w1Uy0cV7A9F+C5DZrBA5Uk8AYV7yh1z/B4vzukkQ7
	 ZWgcZrxvIMofiBFeYUH7YzG6toSdXbDSRd1uv+Dy+LcUTEbI17LHgcwogyeefTNC0lw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=dxdmail.cc;
	spf=pass smtp.mailfrom=dxdmail.cc;
	dkim=pass header.d=dxdmail.cc header.i=@dxdmail.cc header.a=rsa-sha256 header.s=sig1 header.b="H6v5Sa/n";
	arc=none smtp.remote-ip=57.103.78.53
Received: from outbound.st.icloud.com (st-2002g-snip4-11.eps.apple.com [57.103.78.53])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7BC6F606A31F
	for <linux-input@vger.kernel.org>; Thu, 24 Dec 2026 21:17:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7BC6F606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=dxdmail.cc
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=dxdmail.cc
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=dxdmail.cc header.i=@dxdmail.cc header.a=rsa-sha256 header.s=sig1 header.b=H6v5Sa/n
Received: from outbound.st.icloud.com (unknown [127.0.0.2])
	by p00-icloudmta-asmtp-us-east-1a-10-percent-0 (Postfix) with ESMTPS id 77B1D180036C;
	Thu, 24 Dec 2026 21:17:01 +0000 (UTC)
X-ICL-RepId: 01a2a9ea-1a11-78a0-aa3a-626047865fe5
Dkim-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=dxdmail.cc; s=sig1; t=1798147025; x=1829683025; bh=FGnlAdC6uznceIe2wV5g8tFon87YrHvkfmKLtDiiLrc=; h=Message-ID:Date:MIME-Version:Subject:From:To:Content-Type:x-icloud-hme; b=H6v5Sa/ndguC7ualnIeG+p+e6YSBZzxXD1vZs78gu6uEnm+6wqxElHgzwYJYsTBEiRU0jpUcdwZVDbYjfGtXke5DnHCd00lfZZLKjGYXnAbUpl2y9LxpSUWPJiKq3rmfYE6FyLk92QxfeS3e/UVcreKxzOFAdsxvvBFBaX+5U5Mln3Hdunasb5EvgXQVBV4vbJP5yd+QEqtNkATk8VEskpiK/a6kXHyG6lMfmGDn/MXcebt3vm0RFjRvixLmKYxAkIlu3uQQwTUGCN8rum1o1Ji2BpNIdDlKRmxwJhGwS1BuGSBoeDcZumZ30fA6SaIGAWBP3roJsRBEttwt+IhmQg==
mail-alias-created-date: 1790174225171
Received: from [192.168.178.181] (unknown [17.156.216.30])
	by p00-icloudmta-asmtp-us-east-1a-10-percent-0 (Postfix) with ESMTPSA id C6FC31800234;
	Thu, 24 Dec 2026 21:16:58 +0000 (UTC)
Message-ID: <266c5a1b-0c50-4e1d-adff-764f32369a3c@dxdmail.cc>
Date: Thu, 24 Dec 2026 22:16:57 +0100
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
Subject: Re: [PATCH v2 5/5] Input: s6sy761 - add support for ST FTS1BA90A
From: Nizat Mikayilli <nacht@dxdmail.cc>
To: David Heidelberg <david@ixit.cz>,
 Dmitry Torokhov <dmitry.torokhov@gmail.com>,
 Henrik Rydberg <rydberg@bitmath.org>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley
 <conor+dt@kernel.org>, Andi Shyti <andi.shyti@kernel.org>,
 Andi Shyti <andi@etezian.org>
Cc: linux-input@vger.kernel.org, linux-kernel@vger.kernel.org,
 devicetree@vger.kernel.org, Paul Menzel <pmenzel@molgen.mpg.de>,
 Lukas Timmermann <foss@timmermann.space>
References: <20261224-b4-s6sy761-fts1ba90a-v2-0-f6aa24a08f4d@dxdmail.cc>
 <20261224-b4-s6sy761-fts1ba90a-v2-5-f6aa24a08f4d@dxdmail.cc>
 <66162021-5aa7-4b6f-b111-af68784b4613@ixit.cz>
 <32e1eeec-6e3f-47d7-996a-ffa3ee75f101@dxdmail.cc>
Content-Language: en-US
In-Reply-To: <32e1eeec-6e3f-47d7-996a-ffa3ee75f101@dxdmail.cc>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Info-Out: v=2.4 cv=Arh7T+9P c=1 sm=1 tr=0 ts=6b2d8bcf
 cx=c_apl:c_pps:t_out a=oyWFxbOnq+dmhQrAPgaJYA==:117
 a=oyWFxbOnq+dmhQrAPgaJYA==:17 a=IkcTkHD0fZMA:10 a=MKtGQD3n3ToA:10
 a=1oJP67jkp3AA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=fajnDIswKVxD1YtQT70F:22 a=_Rz6fQ0WGzhFMRq6gyht:22 a=ieBkkJByFytZHkWINmIA:9
 a=QEXdDO2ut3YA:10
X-Proofpoint-GUID: NIZ5bTro4Stn5H-Xtt7HIK6-fm1BRuUW
X-Proofpoint-ORIG-GUID: NIZ5bTro4Stn5H-Xtt7HIK6-fm1BRuUW
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI0MDA4NCBTYWx0ZWRfX+Nd4uDX8SjNX
 JPsto33LVf/4Ng0IM9Aj4nzPA+FyDWaEoSs5ErsstEbQe+WpeHWSYBqlrQYMnr0i9U0LyT1Pt72
 OALcPAuf4IrLjYiXO9m0aNh073YqUVwaKB82AjoCIffNP3vxrrGvNotDChazywTvi1Jd73IBIMb
 Pn8dz+lTlEFNV1K+zM/BFm3i8kfUFtVgnqq2XgpXR3+ils8IVUkhRCswi6kB6O29GNHORVReuDz
 +hHRFy9eEdrNG1XZ/WNQB9UlEwCfx0EkyL01PB+9sIp0q4YX9bItHU84ftxSFuKU8j1neduKM5G
 6eQA8cccSnK3fqUkx15AMxzWxSsSeYhHoUuAshbmkK7I2bqkGPiK9z2CwzSNEY=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI0MDA4NCBTYWx0ZWRfXyoTNByadH0yK
 xXP+BHKMArxfjMLcwIGWpUIQEjXO0NscDw2f/1u2mICrqxheps46MO056WiyGJcUk0qGAzvYV/M
 u8SyMUZ5oCkFSjs4bIlfGV4cijDFGyE=
X-JNJ: AAAAAAAB5mgWGBOnPgK6iHMRo3nJZmIt2GB75er/ctwslXrolEzyR6c0Ya8sUKl9ushtZg
 AWJOGZ9kvZSxEhru7vk+MaxG2LTkNuLrABIFo21S8uKzFwIlLqA56VL2SF5ZyZaO5cZPKv
 AdM3HrlMc78TZAMyhfFCH7aB5sTAYozKCwFWWhQ4n2Q1g0vJEPn0cRENybrjZS6RPgDyHH
 EFJSUPH2ERHMJ9Cjh5AD2WkTWLnoc3jJg0i8h7UHJF8R0r5lJaE0VcpIcQNb3nOuu0uBxB
 65xBCqtfMcwKE/fnsJIQGBIoRUl1kosoRw7RUYTH7UuIRT5h6+BDtuuAmQrT+e/S3CyGdw
 1KTEkVjP3R8PkBeHyWxaluZ/q8rpflAN6SwAHE/Ov6os+zM9Hi35IlkJTSeRPn74VyqVb5
 R52eWa11JNid+//XvQ97zc6fORa5JAbs8rqGD+c7pZqB1cfAmC7WQ+rX6GsaqosfQlcQ3J
 sBB1MTCCQe2s3BOBij+2Dtk7CT7PCPiBfLmseuQ/ewNB1Y8G+FoWnS0ef3w0kaWzvhIA8C
 0BdYrjZbuDzM9j/vEdEu99a+5OvFQe/AC0A/KkaUZyGKAsuw/K5n33/QEP/SuwuFNR6C4t
 3Yhq5YgzHJrL3RgaMgvO8VuwzrLQ+pob1rcAlmZZsr29SxAT5yYTvlKTdkwNkXxmt1j0Z3
 ST+iO22jObj7Oo8CQresm90TCwMGk9kyjJb1Xl2zmmdB/Y/ThszzPMzSgnU6vL/sMizBFz
 oAOzNB5PJvkqlutQhXg4qUzr1xV+N3p7zCs5rqVp4O33WHCegqP9gnjAFn0rF130zKy2JN
 Awv/2w1bvONKUSNn+lY+quXnOTXTJ0pjTJW9b1HQIgJKYnWa694q8iB0PRC9f5PcdxT/Bh
 0rpDNfYQDAPIHtbmD2sFxb2jq1LsZ/5yp15fvOlLCAGOvvnWisYGLoK+PSz2JVMNA7Ahx+
 nRvtqGRPX8KNcx1k9v6XtsOFzrmgFPFKUrsUHzPbJSO88YTF2qy4BuZlawrOW/xaUz1I8B
 dNds71wC8zc1FsOghUKkDM3+0pNHcAQysYLkhC/rVFkyIFLouT+hmMtGlyf4nRvbVFpx1r
 UpWRBDw4qjakSI7TghItLExdc4FUDPV5koCSJvvscInECJ4v8WJoI3sN6UA2/3hhFW15MN
 aDxfuv0VmODIqUsFBYcGDUXLOwHdI2/QaXGyN7Rnrkz0qPn2j8LXCN9Eg27onTeZHBktu2
 RNiZNjO+IezAKk3lgP1x8AZG0bzcS8r/dlyek3HE+kRX4hNBkuHj+7XsJZIiNX1ZNju8+R
 Mi1wc3ODiemzbFhMZaZBcDiV5xBJ1JHtNLSA7aqKkGjzMu64JDQLRxWrC3icq9FzW9kgR+
 en+PrUVIrI4437KpaYDvr5M6SfyIFQ==

Hi David,

> For v3 I'd wait up to 500 ms for the chip to answer, and then up to 100 ms
> for the boot event. Would that work for you?

One correction. VDD only stayed on because of regulator-always-on in my own
device tree, and that isn't needed. Without it the boot event comes after 21
to 29 ms every time, also after a real suspend.

So one wait of up to 500 ms is enough for v3.

Best regards,
Nizat
