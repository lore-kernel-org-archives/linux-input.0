Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798044955;
	b=hC2lgVAXOWWtUnjQWhhp8M6OGurrU5MRtvRUeMeIgLAv8sr2ocQvtZ9C5L3fcOx9HKBa
	 B0Gvmm/K1c0jdnL2Xxz7Uetp6zRxkIC8f586Sas9IOvtxfeWP883CtVxLLZoqMK00LE9m
	 WYoisVsDQ3JmiMlH8suhf7VeVfytFqKyB+z0+E8dhr4Ffd/fMpF2INikzW1WoaSX3ZIY8
	 Z8fDL57ZGc6s0HjIpQAU20xaejUyFfHhU9jq0ZIOlXib4/UFThvljlwm8fUX+JCdmWqFT
	 JHqisv/fZHNRJiVF6hie+gdK6oAfb2QBa6S98QmENCsWs0x4GLajdmPlvyNd/8YMDBA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798044955;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=09+tuZvfnzpS1y0EjrxtxXm0rTyyWebUnsFY+wE0Y54=;
	b=KOAuUJMQcg00a5c2FMcG5TuXVerxuO2/Afbd+6sABUa+PJLQuoNowxDmgt43seXxOOKj
	 udIRYM/tiIsZK3dy3cWhoc5IrnIG+ACfiYBVK1McDXLSklwxdqFefOE9JRQbI4/0T9BVx
	 pVISS+3YRhgzc9Y3GbFz7KYBje98OLMUh/BybRWKuZPU+J+KmUrKQ5ohhkC28vSEf5fl9
	 dl8XlTntSZNVUo2ocmNPPk+/zDscuM79IKPp3oUvUFLY6hol2SQ2VLkE4ujnESKDE32g/
	 SYkSNa0BMf5h0/hNf2sW8nifuAXfTjnUgW5W6rlPXfyf2+/7kFxrMQk6j6uBkIHR3lA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QcTLpi1A;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF508606A33B;
	Wed, 23 Dec 2026 16:55:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QcTLpi1A
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8031F1F000D9;
	Wed, 23 Dec 2026 16:55:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798044955;
	bh=09+tuZvfnzpS1y0EjrxtxXm0rTyyWebUnsFY+wE0Y54=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=QcTLpi1A1TEZF+oNPca07hGAx/8sIUMq8ny73vT7WGNnqbmTIF+q6cAE1mV54YKL4
	 j13zOCpcIBBUAaG2oV5G0mSC8eZeeFQuixbpJ2ohSIg7vbv0nzTm4W6Gi0qsDgYetg
	 b4o/rGUe3htzSu/bAqtWWzl0/Ei5EobtP8lNUZD6fPgx6hN+X2aiTu2eWOOJqhcL82
	 Ibg1XX9/xAkYOz/3SE9MfFi4pzgzT2nzv2VytHW6O4lzs8m8b5Yc2IAFFBvpmbiDiM
	 eXESYZh2dmotBB19IHeewCvF+X0i9s/twAspYHWGJrPSo8V7kYDcZF686d+/AWzDUM
	 kh3Tkq2UBJv7g==
Date: Wed, 23 Dec 2026 16:55:50 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: Dmitry Torokhov <dmitry.torokhov@gmail.com>
Cc: Anton Bambura <jenneron@nura.eco>, David Lechner
 <dlechner@baylibre.com>, Nuno =?UTF-8?B?U8Oh?= <nuno.sa@analog.com>, Andy
 Shevchenko <andy@kernel.org>, linux-input@vger.kernel.org,
 linux-iio@vger.kernel.org, ~postmarketos/upstreaming@lists.sr.ht, Vivek
 Desai <aqemail@gmail.com>
Subject: Re: [PATCH v1 1/1] input: adc-joystick: support
 IIO_CHAN_INFO_PROCESSED
Message-ID: <20261223165550.7ccdab62@jic23-hlaptop>
In-Reply-To: <c9c97e679884a68e324f62304ef38ace@gmail.com>
References: <20261222212539.695504-1-jenneron@nura.eco>
	<20261222212539.695504-2-jenneron@nura.eco>
	<c9c97e679884a68e324f62304ef38ace@gmail.com>
X-Mailer: Claws Mail 4.4.1 (GTK 3.24.52; x86_64-pc-linux-gnu)
X-Mailing-List: linux-input@vger.kernel.org
List-Id: <linux-input.vger.kernel.org>
List-Post: <mailto:linux-input@vger.kernel.org>
List-Help: <mailto:linux-input+help@vger.kernel.org>
List-Subscribe: <mailto:linux-input+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-input+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-input+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit

On Tue, 22 Dec 2026 18:00:21 -0800
Dmitry Torokhov <dmitry.torokhov@gmail.com> wrote:

> Hi Anton,
> 
> On Tue, Dec 22, 2026 at 11:25:39PM +0200, Anton Bambura wrote:
> > This is required to use with qcom-spmi-adc5 driver on SDM845-based
> > AYN Odin handheld console.
> >
> > Signed-off-by: Anton Bambura <jenneron@nura.eco>
> > Tested-by: Vivek Desai <aqemail@gmail.com>
> > ---
> >  drivers/input/joystick/adc-joystick.c | 6 +++++-
> >  1 file changed, 5 insertions(+), 1 deletion(-)
> >
> > diff --git a/drivers/input/joystick/adc-joystick.c b/drivers/input/joystick/adc-joystick.c
> > index 71aa1f07bc443..fb10ff4a75546 100644
> > --- a/drivers/input/joystick/adc-joystick.c
> > +++ b/drivers/input/joystick/adc-joystick.c
> > @@ -41,7 +41,11 @@ static void adc_joystick_poll(struct input_dev *input)
> >  	int i, val, ret;
> >  
> >  	for (i = 0; i < joy->num_chans; i++) {
> > -		ret = iio_read_channel_raw(&joy->chans[i], &val);
> > +		if (iio_channel_has_info(joy->chans[i].channel, IIO_CHAN_INFO_RAW))
> > +			ret = iio_read_channel_raw(&joy->chans[i], &val);
> > +		else
> > +			ret = iio_read_channel_processed(&joy->chans[i], &val);  
> 
> As Sashiko pointed out, calling iio_channel_has_info() directly from a
> consumer without info_exist_lock is unsafe, and we should determine raw
> vs processed once in adc_joystick_probe() instead of checking on every
> poll tick or falling back on -EINVAL during polling.
> 
> We can't switch unconditionally to iio_read_channel_processed() because
> existing adc-joystick DTBs specify abs-range in raw ADC counts, so we
> need to keep preferring raw when available. Jonathan, would you be open
> to adding a locked consumer helper in drivers/iio/inkern.c to query
> whether a channel supports a given iio_chan_info_enum attribute, similar
> to iio_get_channel_type()?

Yes, that sounds fine.

Jonathan

> 
> Thanks.
> 

