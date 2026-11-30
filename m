Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796069147;
	b=t7fXIadAXjp0lI7/Hpm05hvYMWnXTDND4BongIi1kP0mAZGuw6bjvBv7xVPGjdhDgqZ0
	 62m50vjJO79qUrf05MSpG/wMXTb1STVfNItZxL9qxeX2d6FqCMmnSjPA5cgRTMoYZCO6N
	 SQxUSDzTcYI4I1kcrD0D198uwnvQtLMjYpPh2Y2ai2Ns8FH4Snajyncx0JaZJPHCc2P8/
	 yvQCGb8IpF6Qi2Ia9li17rkU53xASgjKwaKCGEuROqp8l8h4q8QARUFHq9TNkS0XSiBiZ
	 zMWa6GiIsxI7FUvBTzTLw3FN/4VKnTKuTNf08t2jgUbLIGTEOYJujLgNrXT/I8R/T+A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796069147;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=c3Bkkc5v2+XRPQRqNJmKCgoeNP2qKFd/67oN+wsQOEM=;
	b=4XyXc2CIvlBAmX78G/S4z2bHP3TEIMFoquph630DkthQcobiWX5R4pQ4zLmU8CPx8kvO
	 UiCkXHD9HXW3po/O/pETarNK/F4nP6UnSkMLs2Rtoylyh8z8POXrW5M9HuPcw+i3upoOt
	 cTeV0RNCoqEVLCo/fRJSFCqs/gXpWeQnF1jYwuuLyo2BJutWs7a3doTjzS16TP38O5Swm
	 hlxsuMU2KcNl/ZH+JiaLdphG62iXItjnb2nHZ3wHEV3wbDxQ+QKUr2RR2jPHkQuQr0/up
	 oIxmTKMXa6jFv4p4qOAwBrzGBQN2GTSyl50ta6T5J4FBtzsezO0zlqcbHF5h8Cu7ycw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OraGCdNK;
	arc=none smtp.remote-ip=209.85.215.171
Received: from mail-pg1-f171.google.com (mail-pg1-f171.google.com [209.85.215.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 05C40606A33A
	for <linux-input@vger.kernel.org>; Mon, 30 Nov 2026 20:05:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 05C40606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OraGCdNK
Received: by mail-pg1-f171.google.com with SMTP id 41be03b00d2f7-cde4b4e936fso4999470a12.1
        for <linux-input@vger.kernel.org>; Mon, 30 Nov 2026 12:05:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796069146; x=1796673946; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=c3Bkkc5v2+XRPQRqNJmKCgoeNP2qKFd/67oN+wsQOEM=;
        b=OraGCdNKGoY+/FKseQ4nMrr2Z/wp9o2Z15HbocobNHzckx2OlUGmvtYhEFURanpQUh
         pkdi77t40ZzTQvfSqXJlOs4qItIrGcDnlWL1E+2/T0fYRPS4k8hgf1lVsE5OUz6Q3pYQ
         awoSIOARt2GFFMWQVUjodRNkB1QlZ2haMwEKVRYJ6S+LdmzN4ln86lnBylhSQwWANKgo
         E6GKMLjK2UR5eimWT0Yc8Au0TCc5eZZEsPIIYRm4xsPp3lFBJf47dZFG3jfEYzpqn4VA
         9mygUHH6WS1HcSo3dgJ8WigLS3Qy52OI8n8mzZ0G4EMs2hUsSf67924b7jDeVjtHZgkC
         brJQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796069146; x=1796673946;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=c3Bkkc5v2+XRPQRqNJmKCgoeNP2qKFd/67oN+wsQOEM=;
        b=MINH2w1QdXpxzFJhMpCO0fyCmS4rul50ewdvAz7rQJqx22cetEyf+u0FWKIuPjEhYz
         YJKnx6FzMIYry5sR48TYqQ8VBpV2YtiR6xdI44AFRyzQmHC0mwgAs7PKOr3W7xOuIYdy
         8GN7j/IW5fS7Mh+HE/hP0algy7AqXB8odIfPeep8MVWkHDAIS/lmZ8zPQ6oIKyTfN9it
         5JDKPfwVJf1XV05OfCKyOspMNDc00vCD2Kgg/ybyqPqsuxeR7KIk5Hwom0Jg6Immjf8s
         PhTGJGx1Y2dzRjoGPWcubjIa5Hs9Oi2ne5vtSLQL7YNbHk+/kgDsmi6PVEHt6YHShsOl
         S3DA==
X-Forwarded-Encrypted: i=1; AL+hErFWrBfZbZfPuhfyyXpJXKLGHucgtOCBw7viJUQYj0TilgF53wi+ZFHz4hL872fEARdwfwwUTBti13Z7lA==@vger.kernel.org
X-Gm-Message-State: APuU4Z9KI+q3KVhn6vkFC3TSt9exDvzuKe3vqLi0qw/Q8q6S5phF/4Ar
	1RkHq0DWz3r9M/WK+mtbPnbnw0ko1ElmUsp0XjwG+MRBzZ3swbzDYf/q
X-Gm-Gg: AZFdTZc3V3Fx24o9KiyK++88pyDM50BZS4svA/GCQWY6qol3Z5nJvgeEsNg1p7Uy0eL
	gw/R8VRlgIvqAoWDZjp+Db8zNxa+3zP9U31p0sNnxWGYSFvBEa/Elop/LaWDLyx29ntTH8QQsk4
	BJMJeWJB87YBE4f8ayhK6YCnGFAntT6lRzsF8ZPmF0pm9ZDwQ2p/U9TVPCbKua30OthofJJxpH9
	UuM+scDjwAnlPgrQtcSd2Q0YLiXOQHJL2ZZm250YEe4r3SUea7iCLmA+HGFYBLiYDiCCoeD3YXR
	7gYwS3mLe9qPKUwMTQHXzrfFsErnWa1Wryu9u9H2PVPSgilisxFBMEcyDqdL6qmtEFCzAqoPzck
	Gn303KxF8HzL2W0L+zo/8f61cpRjlXxPgIVeJcr0P3VnDIeLEKPh/MqdiacDFoHcRHL2KrQp57P
	hggfLRGXwml02hHqnlF1/7PIluNtpMbvTJ2TjG+lMLlBFgPE3XctsfZKtgQulw2BGdLhn8aOijk
	0GHsx4ovbHExmWMFR5do/qbIN+WFfQXCgt/MaQikucgGNcpgDjvgeXbDOm7JdOf7wt9fHGXjGwH
	mrtrpe57YDksBnEoLcmgLk98/y/8S3EnxZKahDbW2QbCsne12jd4jlkszqYryC9nrI2/hA==
X-Received: by 2002:a17:90b:3d92:b0:3ad:7f4d:2839 with SMTP id 98e67ed59e1d1-3b41c8e0602mr21267116a91.14.1796069146222;
        Mon, 30 Nov 2026 12:05:46 -0800 (PST)
Received: from google.com ([2a00:79e0:2ebe:8:9f42:1ffe:38c8:d6a])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b40578dca0sm57150845a91.2.2026.11.30.12.05.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 12:05:43 -0800 (PST)
Date: Mon, 30 Nov 2026 12:05:41 -0800
From: Dmitry Torokhov <dmitry.torokhov@gmail.com>
To: Krzysztof Kozlowski <krzk@kernel.org>
Cc: wyibo6109@gmail.com, linux-input@vger.kernel.org, 
	Rob Herring <robh@kernel.org>, Conor Dooley <conor+dt@kernel.org>, devicetree@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v7 1/2] dt-bindings: input: add OnePlus pogo-pin keyboard
Message-ID: <aw3Wy0B5m1J0Fje7@google.com>
References: <20261128081835.366128-1-wyibo6109@gmail.com>
 <20261128081835.366128-2-wyibo6109@gmail.com>
 <20261129-labradoodle-of-absolute-glee-d93f8c@quoll>
X-Mailing-List: linux-input@vger.kernel.org
List-Id: <linux-input.vger.kernel.org>
List-Post: <mailto:linux-input@vger.kernel.org>
List-Help: <mailto:linux-input+help@vger.kernel.org>
List-Subscribe: <mailto:linux-input+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-input+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-input+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261129-labradoodle-of-absolute-glee-d93f8c@quoll>

On Sun, Nov 29, 2026 at 11:57:37AM +0100, Krzysztof Kozlowski wrote:
> On Sat, Nov 28, 2026 at 02:18:34AM -0600, wyibo6109@gmail.com wrote:
> > From: Yibo Wang <wyibo6109@gmail.com>
> > 
> > Binding for the OnePlus Pad 3 Pro / Pad 4 and OPPO Pad 5 Pro pogo-pin
> > smart keyboards, built around a Tinno keyboard MCU and attached to a
> > tablet UART.  Describes the supply, TX-gate and wake GPIOs, with a
> > MAINTAINERS entry.
> > 
> > The compatible names the tablet project the pogo port belongs to
> > (caihong, erhai or iceland), which pins the keyboard generation and
> > with it the protocol extensions the host may use: the 0x3A general
> > sub-commands grew over time, from the caihong (sm8650 era) keyboards
> > with neither wake notification nor backlight, through erhai (sm8750
> > era, wake notification) to iceland (sm8850 era, keyboard backlight).
> > 
> > The keyboard is a fixed physical device, so the touchpad geometry and
> > the product names are per-project constants and live in the driver.
> > 
> > The binding documentation was prepared with the assistance of an LLM;
> > the technical content was reviewed, adjusted and validated by the
> > author.
> 
> This goes to the changelog
> 
> 
> > 
> > Assisted-by: Z.ai:GLM-5.3
> 
> Drop
> 
> > Signed-off-by: Yibo Wang <wyibo6109@gmail.com>
> > ---
> >  .../bindings/input/oneplus,pogo-keyboard.yaml | 70 +++++++++++++++++++
> >  MAINTAINERS                                   |  6 ++
> >  2 files changed, 76 insertions(+)
> >  create mode 100644 Documentation/devicetree/bindings/input/oneplus,pogo-keyboard.yaml
> > 
> > diff --git a/Documentation/devicetree/bindings/input/oneplus,pogo-keyboard.yaml b/Documentation/devicetree/bindings/input/oneplus,pogo-keyboard.yaml
> > new file mode 100644
> > index 0000000000..e76e82ea6a
> > --- /dev/null
> > +++ b/Documentation/devicetree/bindings/input/oneplus,pogo-keyboard.yaml
> > @@ -0,0 +1,70 @@
> > +# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
> > +# Copyright (c) 2026 Yibo Wang <wyibo6109@gmail.com>
> > +%YAML 1.2
> > +---
> > +$id: http://devicetree.org/schemas/input/oneplus,pogo-keyboard.yaml#
> > +$schema: http://devicetree.org/meta-schemas/core.yaml#
> > +
> > +title: OnePlus / OPPO Pad pogo-pin smart keyboard
> > +
> > +maintainers:
> > +  - Yibo Wang <wyibo6109@gmail.com>
> > +
> > +description:
> > +  The OnePlus Pad 3 Pro / Pad 4 and OPPO Pad 5 Pro pogo-pin smart
> > +  keyboards, built around a Tinno keyboard MCU.  The keyboard is
> > +  attached to a tablet UART and speaks a framed half-duplex protocol
> > +  over a shared single wire; host transmission is gated onto the wire
> > +  by a PMIC GPIO for the duration of a frame.  It provides a keyboard
> > +  matrix, a touchpad and a keyboard backlight.
> > +
> > +allOf:
> > +  - $ref: /schemas/serial/serial-peripheral-props.yaml#
> > +
> > +properties:
> > +  compatible:
> > +    description: |
> 
> Do not need '|' unless you need to preserve formatting.
> 
> > +      Names the tablet project the pogo port belongs to, which pins the
> > +      keyboard generation and the protocol extensions the host may
> > +      use: caihong (sm8650 era) supports neither the wake notification
> > +      nor a backlight, erhai (sm8750 era) adds the wake notification,
> > +      iceland (sm8850 era) adds the keyboard backlight.
> > +    enum:
> > +      - oneplus,caihong-pogo-keyboard
> > +      - oneplus,erhai-pogo-keyboard
> > +      - oneplus,iceland-pogo-keyboard
> > +
> > +  power-gpios:
> > +    description:
> > +      GPIO enabling the keyboard supply, held high while attached.
> 
> powerdown-gpios, I guess

Should it be a supply instead of GPIO? And then use "regulator-gpio".

Thanks.

-- 
Dmitry
