Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=212.227.17.12
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798453870;
	b=OrugNxAjfOj85eOirqTFe1hJyytd7PamEBPaqCliEp9SC967aGJnaI6P9uHxjR7x4tSK
	 VQO8jTndp9LOuzJbowBZP02uhBuwPvM7ef/zRYwunImxpziibLuTnx58I5qhzRiklZJOR
	 PN5brL4NqFvIkiwpFAg/pUYnh5Lx8r0x1hcw+xlHTW6pQ2QekYNbR9WyNhvEVLDI6acmv
	 dWM12ypavpqJqverSv0CuMa9LD33IwCtQTryaaxpD5rYsAgswECs00USG+qWJPSJBXxop
	 vkTd3ZTm41Rf9NBiEXHj836HkEV/sopgurtaKOh5NheX9GDF3csavi5O0eHQKJ8DD9A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798453870;
	h=DMARC-Filter:DKIM2-Signature:Message-Instance:DKIM-Signature:
	 X-UI-Sender-Class:Received:Message-ID:Date:MIME-Version:User-Agent:To:
	 Cc:References:Subject:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Provags-ID:X-Spam-Flag:UI-OutboundReport;
	bh=r1vIeWl7AWKvDthh515skWmgSRrco+aWtxZ7RIEGQMU=;
	b=u8OHFuEYvkwJTRfFFE+dy8u/rTESPM7djfEQuiM2gqK8TpS3GVAGcHo48xcL32RbCRWq
	 Tts3106E5KuWIeSde5Q5qfWFzyjiTc4eglAyybFeaZ7LW9kUAbfAk98hfzjhr4n/BP955
	 zlsFO9EFdEFm98OXx4PfodnjIdJmMtIUzDwobmd7aTX4FoUUbo5Hv8dEFp6/M5GhAHq0y
	 XX7VT1duhAo+OhU9+kqHAr+y8gMtPkK7m3oGD622bzW33bp94o+DWgiS6sVCCYHyNIHT3
	 UzZnDSx5eVg9QEO2ZAO1TBYLPGy9f9IvL4YHRpJdditXnNWiaXDWc9dQoJzZd6qoi0A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=web.de;
	spf=pass smtp.mailfrom=web.de;
	dkim=pass header.d=web.de header.i=markus.elfring@web.de header.a=rsa-sha256 header.s=s29768273 header.b=JleUK5l2;
	arc=none smtp.remote-ip=212.227.17.12
Received: from mout.web.de (mout.web.de [212.227.17.12])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 39025606A31F
	for <linux-input@vger.kernel.org>; Mon, 28 Dec 2026 10:31:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 39025606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=web.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=web.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=web.de header.i=markus.elfring@web.de header.a=rsa-sha256 header.s=s29768273 header.b=JleUK5l2
DKIM2-Signature:  i=1; m=1; t=1798453867;
 mf=PE1hcmt1cy5FbGZyaW5nQHdlYi5kZT4=;
 rt=PGxpbnV4LWlucHV0QHZnZXIua2VybmVsLm9yZz4=;
 d=web.de;
 s=s29768273:rsa-sha256:Ri3eL8K+iWF2DEIl0/1GXFUzriNU
   fSMbUfZ7p3/9s1KFLQdHQbyQSkjDl3jZLRH7uciJkhHhHqqkhf2a/95J+C9XMyngvwTuMMcton6
   3Xz+3S7VlruYl69qE5AITO9KuB2El8zNW8gZcUH4JcvqyhqgJaCv40KQ3OQsJ+9hDQ4A0uo/K71
   X150crGWQbwx5j58y4RFxhwLAP65wXuEC7N5+0LnJs8ui/VsHRs4d3im8mG3hrhKR29/LpSi2GQ
   OFDI+/9b3FehKWlxxf9HuWO386paqBH4o7BcAWftpu9nzk/YEMJfmKaDn9loWMvE0YwR4OjQik6
   dXT1NtZBQuin+Q==;
Message-Instance:  m=1;
 h=sha256:
   /9e3KTMZXZ5YSmFHxSBWlXnQ8KtTYhJcPU0ojcQeuUQ=:
   rYYsse2XTuJr4fFMLc/+tf9oK6rkINbOW4D+FeivBBQ=,
  sha512:
   ITHcn0EwHmATt1RfyKgYGxWHpodCTMyY6uWL3PIeRe/u9OTeM/9mfIbDh6M/XNnYTZ49+VOmvFTA7hiblgMCpw==:
   ARADwgkPo1ceAwjHgidLeRmM1C/OovNY3o3QLB9dsvb3mzNaYCrVgDr4BWpMX68Jw7GRi+oPDfJs3bY/H7I/dQ==;
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=web.de;
	s=s29768273; t=1798453846; x=1799058646; i=markus.elfring@web.de;
	bh=r1vIeWl7AWKvDthh515skWmgSRrco+aWtxZ7RIEGQMU=;
	h=X-UI-Sender-Class:Message-ID:Date:MIME-Version:To:Cc:References:
	 Subject:From:In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 cc:content-transfer-encoding:content-type:date:from:message-id:
	 mime-version:reply-to:subject:to;
	b=JleUK5l2Xo2Ka3AfvdxPmh6mB7VDE6/gfuqxGvAdDatZ+NvT/shihsYg0NuovTjG
	 GT4cbVnSTxZEsAYn9AcNOCYPRv0UIAuJt06QjZlXMo9QI6rsJkhBFBpZasvz9hZj6
	 D5T51JerUFLlJdcDCs/EGbqHiDwFYD3amUCUlVjJrJjEEjsH5aliGJaHBxQcCXtDM
	 BWpd11AvWeqT1du2fH1RKUTOAmt1OU/tUOcylK1HySDB9W7lEUFEHiKxCsYUVivM7
	 NiL76pRrD/WsrjoEDxtfOMvBuvnPf/DAh2W8jvBYwyfjLoVlMOaTkC4Doe5+MIVVD
	 210zBj4/7F8aCrw1qA==
X-UI-Sender-Class: 814a7b36-bfc1-4dae-8640-3722d8ec6cd6
Received: from client.hidden.invalid by smtp.web.de (mrweb106
 [213.165.67.124]) with ESMTPSA (Nemesis) id 1M1JEu-1xjld62MeI-0040q2; Mon, 28
 Dec 2026 11:30:46 +0100
Message-ID: <4d8a7f7e-e7c0-451b-9582-23ca3f49f26b@web.de>
Date: Mon, 28 Dec 2026 11:30:44 +0100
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
To: Brian Mak <brian@bmak.me>, linux-input@vger.kernel.org,
 Benjamin Tissoires <bentiss@kernel.org>, Jiri Kosina <jikos@kernel.org>,
 Sofia Schneider <sofia@schn.dev>
Cc: LKML <linux-kernel@vger.kernel.org>, Stefan Ghetu
 <stefanghetu9@gmail.com>, Stefan Ghetu <stefan.ghetu@nxp.com>
References: <20261224033418.3235929-5-brian@bmak.me>
Subject: Re: [PATCH v2 4/4] HID: hp: Add support for HyperX Cloud Alpha
 Wireless
Content-Language: en-GB, de-DE
From: Markus Elfring <Markus.Elfring@web.de>
In-Reply-To: <20261224033418.3235929-5-brian@bmak.me>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-Provags-ID: V03:K1:CygjBazQPAkioa1aiVD2/i2K7IwBO1XbDnp5f8tm+UiPBO20jk2
 LinGoQvwKh42AFxmlfMdNvIEpxwEVHYj5Tt2YrIQtniusAF/z+8CFOdICz0JFKurv149MXs
 sAST5eOhC253QBmmpnNJsLnJHAZqcDpQ/vGlOHXEHlAPXfIvGGf45qfPzlNIgOYMiTbEC7i
 69U5FB+WWWQpYzvjFgecA==
X-Spam-Flag: NO
UI-OutboundReport: notjunk:1;M01:P0:0B5HkDkAEfE=;cEEFiAxouSEtCdPzjC37ksq6zKE
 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

=E2=80=A6
> +++ b/drivers/hid/hid-hp.c
=E2=80=A6
@@ -174,11 +194,20 @@ static void hp_headset_poll_work(struct work_struct =
*work)
=E2=80=A6
> +	spin_lock_irqsave(&drvdata->lock, flags);
> +	connected =3D drvdata->is_connected;
> +	spin_unlock_irqrestore(&drvdata->lock, flags);
=E2=80=A6

Would you become interested to apply a macro call like =E2=80=9Cscoped_gua=
rd(spinlock_irqsave, &drvdata->lock)=E2=80=9D?
https://elixir.bootlin.com/linux/v7.4/source/include/linux/spinlock.h#L642=
-L645

Regards,
Markus
