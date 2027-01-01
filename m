Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798787978;
	b=wZHSQWQJ8xNYWWYoVJUX0EIw+q95w80YbEHVHtV4TCvsS1Uq+K13bhYzAMS+sHKD6tBT
	 zH/ctvLCiMkE6UU3mtHS5F0gVWIw55GzNRM+toeAjQo4fI0aqfIJwHP4iKvQAqTdLEsCS
	 22oIUo4VDdnD5OG9LUqxfDxkbKB7e2jWYhVDRcZNhacfFK8SIUXvg/KnS9kq1YXExBvSC
	 wLTDQ3d6rUPBU3t7u5qtdGMwpwtqgAj8FGdpqQXzV5m+nSs9O+ZVdWhgYbr/UIVwOpgbJ
	 tKAVRiQUyg+pnNI5VGJ7NG7kfO+AbKUxVB6y8AOF6+Re9E7wd1OxnNMBrtdrptns0Rg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798787978;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=6P+VWGT80hV3YHFOd7sTua2DcTgj/SCZr5C71Js1QgU=;
	b=tkSYD+cfb/kqtQwDQlMlrP4fP2OOS8B7DEskKnN8jgA+oVYayAqSJ8WvnTvgFJoWAoRJ
	 i3yFVAol0vR4pKdwUgMM9RK7Z91CG8SWXqXagrLhDgYfIWPVQGNLONZOdrtO9r9iv080Z
	 9Q4vUSfLQQ3p0huvmSBS42cfizKEI1JAzyiEhF2T4+ecSwo2pjf3nlFmucSYTfY19oeSz
	 5DqrRhnYdVo4Hdv+xBawi/uDlgvRjopxw6H6cB/SVBT6iAxXLSNo7jr+mSgAmFQvzvKDh
	 2sJjqSpP0Rq2koUiyQtgum64firpDVtCXwowhM/ggA+nTOoyAd+6HnQcNUFhGe7PrFQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hWvvvVeA;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 62388606A31F;
	Fri,  1 Jan 2027 07:19:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hWvvvVeA
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 043621F000C4;
	Fri,  1 Jan 2027 07:19:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798787978;
	bh=6P+VWGT80hV3YHFOd7sTua2DcTgj/SCZr5C71Js1QgU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=hWvvvVeAHY8LN4hw8Ski5XK5Z6KcXjwZExdg1QKBZQwTfccWqOGoDEWVJOHoyCYRW
	 2/OD9fejsgZjTVwJxntqzGobnvVYC4mG/SGUOWOAviNzZtgqdmQwiznspI5rPTOqoa
	 s6RbkxGaQ7ccJjZb6dJQaV7g5tU80Ziav/c8aa9yKfXudX0W6qkEvRZ+v6JC+qtPB0
	 u1+kFXxwhKUYFSkgxmm8DKavrb43CPzn1/pnkSSmT1jTrcnQKaLne9an5kAHRc5q4H
	 PC1g8acdYnCSH46Ti2NjEy6LsoI8CT54hblNO751yZpXtNDpdAhMSGoJiQLlJMS5SG
	 YDOxgt+fdM54w==
Message-ID: <sashiko-outbox-294543@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v9 1/2] dt-bindings: input: Add PixArt PAJ7620 gesture
 sensor
Reply-To: sashiko-reviews@lists.linux.dev
To: "Harpreet Saini" <sainiharpreet29@yahoo.com>
Cc: linux-input@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, dmitry.torokhov@gmail.com
In-Reply-To: <20270101-paj7620-v9-1-9fa842085045@yahoo.com>
References: <20270101-paj7620-v9-0-9fa842085045@yahoo.com>
 <20270101-paj7620-v9-1-9fa842085045@yahoo.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-input@vger.kernel.org
List-Id: <linux-input.vger.kernel.org>
List-Post: <mailto:linux-input@vger.kernel.org>
List-Help: <mailto:linux-input+help@vger.kernel.org>
List-Subscribe: <mailto:linux-input+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-input+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-input+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Fri, 01 Jan 2027 07:19:37 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] dt-bindings: input: pixart,paj7620: restating entry count in
  linux,keycodes
--

commit d897864f010cc9bbef350dcb78b8572746c45764
Author: Harpreet Saini <sainiharpreet29@yahoo.com>

dt-bindings: input: Add PixArt PAJ7620 gesture sensor

This commit adds the Device Tree binding schema for the PixArt PAJ7620
I2C gesture sensor and registers the pixart vendor prefix.

> diff --git a/Documentation/devicetree/bindings/input/pixart,paj7620.yaml =
b/Documentation/devicetree/bindings/input/pixart,paj7620.yaml
> new file mode 100644
> index 0000000000000..e18b6d911e732
> --- /dev/null
> +++ b/Documentation/devicetree/bindings/input/pixart,paj7620.yaml

[ ... ]

> +  linux,keycodes:
> +    description:
> +      List of keycodes mapping to the 9 supported gestures.
> +    items:
> +      - description: Keycode for up gesture
> +      - description: Keycode for down gesture
> +      - description: Keycode for left gesture
> +      - description: Keycode for right gesture
> +      - description: Keycode for forward gesture
> +      - description: Keycode for backward gesture
> +      - description: Keycode for clockwise gesture
> +      - description: Keycode for counter-clockwise gesture
> +      - description: Keycode for wave gesture

[Severity: Low]
Does the top-level description for linux,keycodes need to restate the
count of 9 gestures?  The 9-element items list already enforces that
count in dtschema and input.yaml provides the general description, so
the redundant count or top-level description can be dropped.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20270101-paj7620-v9=
-0-9fa842085045@yahoo.com?part=3D1
