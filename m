Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796032639;
	b=NqV76pTEsJ/Qw1cEP6A4Nmca9h48DX/I65Jddl3udldKXBLS+0zcX/Y49vpDdAPmzWYh
	 yedwz68Ej0iJgdCmHnBnsdnbs7HA8GUYw0InkyzS9lF0+Q2UH8Bsfl+ZIdEM0yNULuJV7
	 9q9dutGMxggMMMkhUZvuvLcBoa9TlpE1CjjjaJl4lu1tVVAA/p21UsTpFB1fMJsZQApcS
	 kKN7J20Jp79FQkoATeElc9JF/y1rMo/gpoeMwRc7yZRIems44RuuzbHaQPEZzB4Byl735
	 rONtgM4cZanBwJ8kz2XHmAsf0O7D0wBWPWZOin00Q7Cbe23gztL77ALMV79NYjJxxOw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796032639;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Subject:From:To:Cc:Date:In-Reply-To:References:
	 Content-Type:Content-Transfer-Encoding:User-Agent:MIME-Version;
	bh=iK60ocFjEAVHc6Rin0QYxQpkGro4UYmt60daqH/xH9k=;
	b=2/qwuTzqWpgyrYxDfV+qmqxnN1ihRpOr1tI/+LoI4HWvNeApz7ifg0NLw1mapXdrUWuL
	 zSpntYn49xkAgNA1O+mW3cQhXP5coMBlyFzWFkuy6pq5m14y/0WTv3ZDN3hpm5yK6QfBl
	 FBjLTDd5p7t86PUAkXEaaHyp2ojjYD1ip6o5kvJ5+liFWniUccLgGjn/hF95fOiODcn3/
	 SIBqyrDpJPeQfDP8FNRMYI1FHfajlMVb0qnemfei9JyFtLUfXzpkm+3qiO151/0Q5jc3X
	 usTO0vRMLAB8RXglWboQPIL4+Q+j2v4xZKfItZtDFrF7/9vj9qFYNCp7xQztbYWJaDg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=FlvEDxRQ;
	arc=none smtp.remote-ip=209.85.221.51
Received: from mail-wr1-f51.google.com (mail-wr1-f51.google.com [209.85.221.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9B346606A327
	for <linux-input@vger.kernel.org>; Mon, 30 Nov 2026 09:57:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9B346606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=FlvEDxRQ
Received: by mail-wr1-f51.google.com with SMTP id ffacd0b85a97d-4a68190a2a7so8807560f8f.1
        for <linux-input@vger.kernel.org>; Mon, 30 Nov 2026 01:57:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796032637; x=1796637437; darn=vger.kernel.org;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=iK60ocFjEAVHc6Rin0QYxQpkGro4UYmt60daqH/xH9k=;
        b=FlvEDxRQvSnxStMmR90EdAFWTGggowORGm5tIGMwPaSm2ieHAJeHBWDx7zXEr8WCqn
         3/VihOM9FOd2kv0/BVHD7IPtVTaZZkXNfYzjdOq3F1+ExyzRTy+ct8CyZPODbfE5WQtw
         ae/sZY59qzfezO7vfXrOE4Bo1S4zcNUB1N8TZh3Vy3ThcyU3F3qsIqSaf+MiUoyvwtNj
         W01WixuRQ9T6htOeRdV1ru59VCq/kpPqgFQeGXrbBmi8SCGhqPiO8QRYn7d47fZXdwv1
         mWJH+q/HHMYZaZQqLwAYZfFbX8pb/8sajA3DlxYmMoK3yeRN9ndf0fNrAtzgDLxxVSiP
         CcSw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796032637; x=1796637437;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=iK60ocFjEAVHc6Rin0QYxQpkGro4UYmt60daqH/xH9k=;
        b=oWzM4uAWr3tC88oAvaPDggCeVsM9q5oNjNNUZVtLuf+VjqrYObZD65B72LtvrTdeOS
         jacWRFHGGWE3rUznS+ppGmKIo9Ii8FZ0gWhWDVu23IhvOHqDAItszMc87vKTF8NqLeAZ
         osJX6PqbZm+blg3nDHb699Ycz+VyrmScgQazZP0+i/L7jwwodqJo2eDrIz2ccq45IWVN
         r5cKZOjV4tkO+sUo0UQbq7UJX/cRf+Aea1BlxEjWuVB3eYCB5KreJVfjg4EGG7yqfKFj
         GZyTSDsw2P2ARY9YIzi0OlY314JYSaXo8Bd/B1/Pjd+J84Aj685E8q5pWy1kB9PEFJsA
         Ixag==
X-Forwarded-Encrypted: i=1; AL+hErGbGTMQ0oxQm7BK1z7JJwn/hVDol05f1ZWlGYklfne+bvllaxp4kETqdQjg3h4cibckRZ6ebUEHrCPFlQ==@vger.kernel.org
X-Gm-Message-State: APuU4Z/rJVV/HS7mohDkN1WFELvDHvKswt75JwTmmfMmG5m6d7yREOTN
	NLyY4sqs9SmivblmWHwWZkgiIig6LivJbS67+ehpwn6VJiCxgqnrZOOaONBquFBEKnY=
X-Gm-Gg: AZFdTZez3eJIf9kCvznHAt3M9Z7oJJpBKkz7bDuopAzfiAmdjT0KaHkcrpZeIcu9csr
	MLkL+nh4sDgR5XTykHKjvRDy7jIXiPZeEqB3xWHE18SCeXzCZx4R9ZKn41dgBBnLKfKpbxXQuuL
	uY1aHoYa7jPU+uELdRENA0YFNg9+GE/5UVkCaAvW5l6YgIN1+NQCuskbtOtaROL+FGQ10M8Dynx
	LFJc4wdyFIMglKRDpp/+lGDJD0aSkc2xknwe9v4D+tifohNOiQlfeg32kFOP2ldjOoPCgAxhKr1
	kzsEZcY+pLknBwInsGdoUa7L8nGBDIUSWe23ZmI5ucEgFzycvW6qDrwDgvYZs4fecPcM6Tklp3I
	+otC0n/9eGnWq6Bhnrx++RLCGMY9bde5iD1JYeMQlOXZT9If2cqPNFjYSxEMyyw10WH1RxXx/sI
	FybrUMue50WeLzf/gS/ZEPeh0eV3HlDz18V2ZJgRXMD7t+3OCg/b0YJz3M2+bmts8RkCONTTGtR
	P8APJ9T8wcpjrwQexGSLsvj20CsHAWEwjnuvklsrbdRx/2P1tfQe1EpU410oXZrm4HoP0EPeFT5
	umOczWuysUq0V1TjQU+7GKMAobhD+9mu7m4=
X-Received: by 2002:a05:600c:638f:b0:4aa:2339:a375 with SMTP id 5b1f17b1804b1-4bb8880607cmr628677485e9.13.1796032637155;
        Mon, 30 Nov 2026 01:57:17 -0800 (PST)
Received: from [10.1.1.59] ([109.255.181.4])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb8533579csm781540715e9.2.2026.11.30.01.57.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 01:57:16 -0800 (PST)
Message-ID: <ff91db46fb6a98d3f600f1e7553d544416318554.camel@linaro.org>
Subject: Re: [PATCH v2 2/7] Input: s6sy761 - split into core and I2C modules
From: =?ISO-8859-1?Q?Andr=E9?= Draszik <andre.draszik@linaro.org>
To: Lukas Timmermann <foss@timmermann.space>
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
  Conor Dooley <conor+dt@kernel.org>, Andi Shyti <andi.shyti@kernel.org>,
 Peter Griffin	 <peter.griffin@linaro.org>, Tudor Ambarus
 <tudor.ambarus@linaro.org>, Alim Akhtar <alim.akhtar@samsung.com>,
 linux-input@vger.kernel.org, devicetree@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-samsung-soc@vger.kernel.org, Dmitry Torokhov
 <dmitry.torokhov@gmail.com>
Date: Mon, 30 Nov 2026 09:57:33 +0000
In-Reply-To: <awz3XATT4k0l4T0Z@google.com>
References: 
	<20261128-lat3st-google-raven-touch-upstream-v2-0-1be5c1029087@timmermann.space>
	 <20261128-lat3st-google-raven-touch-upstream-v2-2-1be5c1029087@timmermann.space>
	 <awz3XATT4k0l4T0Z@google.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.56.2-9+build1 
X-Mailing-List: linux-input@vger.kernel.org
List-Id: <linux-input.vger.kernel.org>
List-Post: <mailto:linux-input@vger.kernel.org>
List-Help: <mailto:linux-input+help@vger.kernel.org>
List-Subscribe: <mailto:linux-input+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-input+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-input+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Hi Lukas,

Thank you for your patch! Great to see others working on Pixel :-)

On Sun, 2026-11-29 at 20:12 -0800, Dmitry Torokhov wrote:
> Hi Lukas,
>=20
> On Sat, Nov 28, 2026 at 02:51:29PM +0100, Lukas Timmermann wrote:
> > =C2=A0struct s6sy761_data {
> > -	struct i2c_client *client;
> > +	struct device *dev;
> > +	const struct s6sy761_bus_ops *bus_ops;
>=20
> Would the driver benefit from using regmap instead of
> hand-rolled transport accessors?

For an example (there are others of course), commits 5338709089b7 680ef5791=
5db
did a similar split into transport and common code.

Cheers,
Andre'
