Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=212.227.17.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798910237;
	b=0NCKa6y5gFseYpTpIARqgXwvgDHHYTBPj5eBL5s4OSolAN9IQrdSlYoV0tHOre7CLSR8
	 S17j7iVSYuJPi2rVC9f/K3B5VDmOtsLw6DfYIBsVgKLOCVP+0YA0XR2aQECREEGhSELHL
	 aDdJ4lLRwGO4jkX0PpnupXNl/EiFUPW2pPrnstshFPuhrzTYnZtXLgyicpHY4u0wKoMFq
	 S6wA3K5U5AD6j4Of1z78AWydPMMqUpV4eJr1Gw9TvU74/d4mzbZAHgBz6tscai7TLraSe
	 5EBNhdadz7ASvKRUg08n6ulgrbSsyksqsy9NVid8QSzoWAZb+muLAytk3v063UNv13Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798910237;
	h=DMARC-Filter:DKIM2-Signature:Message-Instance:DKIM-Signature:
	 X-UI-Sender-Class:Received:Message-ID:Date:MIME-Version:User-Agent:To:
	 Cc:References:Subject:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Provags-ID:X-Spam-Flag:UI-OutboundReport;
	bh=2UyVEZpDQm35XFeVvWFFx0bPpCmG/VUDzy3XDS/AgwE=;
	b=zRcA3tRxqCLsCcOwdwTgOgyynhLmNhdXLCqQYztdOuiKnc7WVh9+WpQUeWWIZ3G35BGS
	 c1q7zpwtDwqLMPwSuVUnzbQD8wHW0F7Wm/l6faz8l5nrxyhjHG46s9hObohsal1vhzb5/
	 nifLg6fpsHeJjBrvoNzi90AkK6uT/TTPrBKn/bUIdajAzX7FqIJMj2lqXtGvR/HpaG7Jb
	 FXf4iCOoNgRbd22f1buH4aT6qTq66DNICaSCHDAuUxjyIsvXP52/DTSKviCGup3tOlObw
	 HEwSx965rud/RqPrOQghqGsIOXpzlNcoDhoLIBp7KFnRx6JbAuz9rHimLILLlGbKqVQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=web.de;
	spf=pass smtp.mailfrom=web.de;
	dkim=pass header.d=web.de header.i=markus.elfring@web.de header.a=rsa-sha256 header.s=s29768273 header.b=HymEAp8r;
	arc=none smtp.remote-ip=212.227.17.11
Received: from mout.web.de (mout.web.de [212.227.17.11])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E98FD606A31F
	for <linux-input@vger.kernel.org>; Sat,  2 Jan 2027 17:17:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E98FD606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=web.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=web.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=web.de header.i=markus.elfring@web.de header.a=rsa-sha256 header.s=s29768273 header.b=HymEAp8r
DKIM2-Signature:  i=1; m=1; t=1798910234;
 mf=PE1hcmt1cy5FbGZyaW5nQHdlYi5kZT4=;
 rt=PGxpbnV4LWlucHV0QHZnZXIua2VybmVsLm9yZz4=;
 d=web.de;
 s=s29768273:rsa-sha256:ZrZbckrN1APCtpRDR9YjQ7s4kVZH
   Z/YQcQSRayBfcnazzq6t4tyhW5ueAVUd5F7I2cAs89Y7zxBHksTrN1x2fI/SP+H6pB5245haiAM
   R0uva54Xvkfxow5jVcgjHb8iY2LwRnsTj2ig25psISro5eIDMOrHSYBjHO00kJoqNK0rIRvTYU/
   x9BdWpnYJPm+8K1Ob6WnFsQoVI0vNbViCTLmk9on/bO60LSGzyOTSPas9BC3rmScrKvDiEeFd1Z
   gosIDrjAS3gSpu2yhY95G3XmOLCx2KHPiXeKQhdw7SS8zRrUAKRKJGSqODGHQzyHF+mgtMMXlXE
   y/L2eGCRb7zUbA==;
Message-Instance:  m=1;
 h=sha256:
   xr2SncI48o2tXuutvxIrYVGT8k3NuZSb2nVbok/oRf8=:
   2iQ3IG2N0xIsdNDVCoqsZtFJ9KQyZCgXeuIZkR9us88=,
  sha512:
   tBTadlEzsfEtHfhpHYfkm3tk0ZDUwNRzU73NMfD7dbL7G2LCevkhJxvvW3j/KWP5Qc0n8BIZ9wkEHV0WuudXcg==:
   E47YGVebh5bClmx7/x+tFxQKFREoIWTTm/Z5N0dXRUMe9gKe1W4qzk8dG8hbTR+VRcKzX4VOit8FJlPLjLbP2A==;
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=web.de;
	s=s29768273; t=1798910213; x=1799515013; i=markus.elfring@web.de;
	bh=2UyVEZpDQm35XFeVvWFFx0bPpCmG/VUDzy3XDS/AgwE=;
	h=X-UI-Sender-Class:Message-ID:Date:MIME-Version:To:Cc:References:
	 Subject:From:In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 cc:content-transfer-encoding:content-type:date:from:message-id:
	 mime-version:reply-to:subject:to;
	b=HymEAp8riNkVPCIKPaHeV1n4S/N8RzkxYq6ZRYjROKNTbr7H4PEZw5siQhSj5urg
	 XWfZEULllewY568C3+j2f5P0cTVXlHkC3wC7qDidjGkNBj6mlwMTjvnaAOA7vASQD
	 HCw5zFL95xyZ/b0qMClfAcsbRA4EEdLqL2ccR/3WwCj7bRNL3FZBcclZ+JJ5LBJ4T
	 nhrYUXlyMZtDnkMJ41kLb+NyrD3+IfkC6Bwzi7m2CWVgS6DstwI6oUxoLj3C53/GW
	 TP2gDgx9SbBvawoH8nWdneEPSwJ9qTh+iC2UlBI5nRZAMFwvqByYtoKgfXCNcK2RM
	 TGXoXjCMdkEeCaXRiw==
X-UI-Sender-Class: 814a7b36-bfc1-4dae-8640-3722d8ec6cd6
Received: from client.hidden.invalid by smtp.web.de (mrweb105
 [213.165.67.124]) with ESMTPSA (Nemesis) id 1MFaui-1xWG1i2AwQ-00AZwN; Sat, 02
 Jan 2027 18:16:52 +0100
Message-ID: <cf58a87a-819b-4e4b-bf80-8ebd05cc9dc9@web.de>
Date: Sat, 2 Jan 2027 18:16:50 +0100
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
To: Adrian Arjoca <ardox@axos-project.com>, linux-input@vger.kernel.org,
 linux-iio@vger.kernel.org, Benjamin Tissoires <bentiss@kernel.org>,
 Jiri Kosina <jikos@kernel.org>, Jonathan Cameron <jic23@kernel.org>,
 Srinivas Pandruvada <srinivas.pandruvada@linux.intel.com>
Cc: LKML <linux-kernel@vger.kernel.org>, kernel-janitors@vger.kernel.org
References: <20270101141939.61434-2-ardox@axos-project.com>
Subject: Re: [PATCH v4 1/5] HID: hid-sensor-hub: Refactor
 sensor_hub_raw_event() for readability
Content-Language: en-GB, de-DE
From: Markus Elfring <Markus.Elfring@web.de>
In-Reply-To: <20270101141939.61434-2-ardox@axos-project.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-Provags-ID: V03:K1:Ya7aUZTIaY/INz3abhOodNg8TCMSohLE3J8kYuBqqAKQULWK3ro
 3CG0K9w7HBBzoIGg5ukSsyS74TRyfv0ntyQUqtc25pgIifJIoeiJacyIL0hRJwf4uCEzKSO
 oU8ZRS2dPFlt44PJBoWyGWMc4DW2AK/529gMHMj1b0bv+ABhwynYFRoxzMNLBkSbTbY2Tdv
 GuCL8sodSNrMn2pmWL3JQ==
X-Spam-Flag: NO
UI-OutboundReport: notjunk:1;M01:P0:MQuA5JKCGH0=;M9M76zjwq89acaWotILXKL26lMJ
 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
 hR2GK9cA9g0AyH6/fWqdwg7n

=E2=80=A6
> +++ b/drivers/hid/hid-sensor-hub.c
> @@ -519,6 +519,54 @@ static int sensor_hub_reset_resume(struct hid_devic=
e *hdev)
=E2=80=A6
> +static void sensor_hub_store_pending_value(struct hid_sensor_hub_device=
 *hsdev,
> +					   const u8 *ptr, int sz)
> +{
> +	struct sensor_hub_pending *pending =3D &hsdev->pending;
> +
> +	pending->raw_data =3D kmemdup(ptr, sz, GFP_ATOMIC);
=E2=80=A6

How do you think about to check the return value for such a macro (or func=
tion) call?
https://elixir.bootlin.com/linux/v7.4/source/mm/util.c#L125-L142

Regards,
Markus
