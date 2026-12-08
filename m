Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.219.49
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796767883;
	b=aZSg00q762kyESQmfudWVf2RSkfJvpSkzdhCloRhY72XUvxWOjtW9GUKJYIpiSC9yKWV
	 WyChQyucMXNOlSJ3WboGcvOd3mMzNg7W+u7qWSzfkeZP6ZGjynMJda2NGztunI9cYNMlh
	 sPA4j8xpx8cd2pyJl18uY1bOZI+BcpfaYf85jvZmW3ndc5lwD0C5TgXQxcFUfmpGQGUwI
	 O1COaOLmrM7tx0+FFLU9IBTSZ2BVeREBIPV/Dd5IbR/3pxecsiEyZZGHEmhGyE6fyc9JW
	 p7yrl62VK5bImluXcVL9Va8cgTdUEVQf+cgZA8xBYSixPJ18gGmB6NeMucT9NkafNbw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796767883;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=MCJo2sUWENCYiWYDHolKs1gIVBjTpgl+pHhRKdOXVQ8=;
	b=G7yRoXoEcUB0LftTFXjldx7fwAIASF0aiZzhPHLD88nWB8ZdktpLwwx30MxyNczK7vtD
	 ejsy+WhmsCiUlSv0nM50tt9vMmjZ3FnMk5eNpy1ADOzpgObHDNqtxAd7Boho1MMmv2IaV
	 eEDdwNXZRzJLm4sdtpXqY5ip3+PLOp9oLSlxng1TeuVYo7Ak0Y8zqeCRycOIARIudKgfT
	 bEZfsB+cEZPLBSSdhIJpttG31T03Pags1cYhOQSU5LaCrXH9DZ6nRuBguKOanUGuNdrvD
	 ieTcvFBfhDbLBkh5tHkIhKVHhYQhvGMldU9rKdLPaKK/BRQuc7aAQAfT6LrXPA9xXDw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MiLyrF8p;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.219.49
Received: from mail-qv1-f49.google.com (mail-qv1-f49.google.com [209.85.219.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C764E606A330
	for <linux-input@vger.kernel.org>; Tue,  8 Dec 2026 22:11:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C764E606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MiLyrF8p
Received: by mail-qv1-f49.google.com with SMTP id 6a1803df08f44-91e8a05ec5aso3107076d6.1
        for <linux-input@vger.kernel.org>; Tue, 08 Dec 2026 14:11:22 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796767882; cv=none;
        d=google.com; s=arc-20260327;
        b=hQIe9HUpzjNKk+13a/waY6KfE+zB345r/PPRk+9oQh11yHqJxcIHOW2eQ3sTDa2uwV
         Hj02PWXiCohQ59wENxjUmZkfsrKKVqW3vwfpMqfuNYYDHW6tcrswq1ugJkwxNsO2Me6Y
         dvUbKH4eST+jM8hhx9U+zbdw/M3lKm36/PcEOb84jT1BIhUKUdAYITFhINoWjfZ9eS46
         jwUTgpB9im1/sf+1f2jK3VYQdnn4stZs2+ZvuuBewwMuUZy2g2oNVnCr7DjwPwp1hBMX
         MtKvmwnpr4r8NvDKChtYPcajN/OlxKWdgQx0PYdLzyv6FGcfzXn+n8TguCUa136nqA/t
         +Ydw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=MCJo2sUWENCYiWYDHolKs1gIVBjTpgl+pHhRKdOXVQ8=;
        fh=AqX3fxtKDxxWy2PYSvQdUIRvqVap27wXBtP0WCXDYkI=;
        b=Un939OdBoBtkSuiZKtLFTduFKpIGQ8tTn63puVfhLeBVBWecdxK7qNgbLmwgRzHwym
         pzzBAMG2c9tinQI/PSAlP6Au53E905xtVaQfCxDfPcFM97oz43QxShjlF3fWGJ+cYMMM
         KZp/D5icKMexPNXdNxTpDqvjLY/Jt3z/RIuwohBIRrBiaYa7HuSQ7szGk+SucnJhHV++
         revhlARMtG1WmmNfggamyNDzxLAwce/sVKNGG9grjgehXRNEM4u6ua4GYI1V/NsHl2Qs
         J5RE2Om+FMrwOVzZ3V5iNxPF734lrsj6D4dDh0TXn9RkjUyE6yeNekyrsuPhLf/Zg20b
         cH3w==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796767882; x=1797372682; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=MCJo2sUWENCYiWYDHolKs1gIVBjTpgl+pHhRKdOXVQ8=;
        b=MiLyrF8p1wA92I50DV132PbEwL7UbU+yBazZ39YVeb9wID6aQA55GpImcEOitQdEVK
         BzYbco4HLdBkteFAzARWhVPGgBWqOpCmRDqNKd3NZ1HcQWeqyWW9XsxgOLU/LYG+OZiw
         P3NOxe3UZ1a15pHSokOMO//afeDja52XkiVKrM5JFFEByjoR1YUO+ZePhNwMfW1KAabE
         vu5/XFcNdq1rGrLucH5Ixr2eMM8xBa0G81inzx1M/gu9p5tG1aMjHuNL8CSIpP2gy8XZ
         9lc+jLW8+FrrczOLWuTXJl37uF29kM02r4ZX3a/BOemGHUGSmJraZ5N8KeBsTjir3SPd
         BlSw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796767882; x=1797372682;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=MCJo2sUWENCYiWYDHolKs1gIVBjTpgl+pHhRKdOXVQ8=;
        b=XkNctx9HKsRcwfxPguMw1u30O4J1lgPEQrmSP0RWNTA9FrcFnqounSAt92Hfdbd2CJ
         MLOnGGtl8AElli2Gt9PaZConJSOpCwjU4kDJYn/qblweb8Iue/Pp4L+YZiF2nG3iF+Ye
         vYsQ+rEiIeD9Z6rRDiuu7nrwtRrf7SZCkPhkBD5xpr8QnNCXMDNTRkROnBSf2aZfvoNh
         98WF6YuXPLgbH/Mwbz6vUZkWcikOO6MD2EWvPCinTlwmegyvpjwyCM2wBBL34rZnI48D
         7YZk7b28bAf5AkBQjojT/PXx49aHxB/5tlKMW69U0ckhfNxqi0+mLPsbaUDFmNGVgrKg
         9PwQ==
X-Forwarded-Encrypted: i=1; AL+hErFgFbb9gSxyjy9bJIekzRPT/pdXTQM6OOpz1u3XCqWwqqYDizHTn7c12U+K/sELrLBuoPtYNDjW6K/xaA==@vger.kernel.org
X-Gm-Message-State: AB4q+uFUeXdDRssJYM2zJON9uflR0giaF2l0czfljaZgqSiyxsiYhgLl
	xBF3/rzigrvvjiJIFxl3Dp17kap/EXfYUUgVlMriutYjYiVpTPEf8oPoVrKYL/3xnh/uaXClZW8
	GOYDwC4t+TiUOqo1SsZMwpKiC04zinMw=
X-Gm-Gg: AZFdTZfg4QjnayDjJInpDQvWbWC38vm7+FPvWkf8GQZuGJ02/0KYTojawHJcrvBJOeY
	i78N2vLdY59ezqiAV1GnunZ8firviI3gZOl8TVAUWnbMNY04qXm/FrHL2/lgEyMq/lmbOPde3Tq
	jFcGzp9vxH0Je+LgzUcxP2cHrviTw90PZFOoIlyJGmV/vWXPPkeVsWggUGGmM5IWGtxZmb5miL4
	/UfvqmWDb6bDKR4jP4/b3KiTPKT/NVEW58qV/BjiDdND41C85wYnj80GxednTExlTrHBn4aAmvD
	ueeZsaUHKOnZCv6DmoQMsFqhRfdjbLbsfOZ8ChRF7jVtiyMo1pjDelQWFlfA1skzD1poxkgkHWv
	L/9+X/UPZbcSZ8QmASww+QTIhyKirZcLhL6ovXQ==
X-Received: by 2002:a05:6214:400c:b0:921:d9d3:8136 with SMTP id
 6a1803df08f44-923c3710612mr8327186d6.44.1796767881459; Tue, 08 Dec 2026
 14:11:21 -0800 (PST)
X-Mailing-List: linux-input@vger.kernel.org
List-Id: <linux-input.vger.kernel.org>
List-Post: <mailto:linux-input@vger.kernel.org>
List-Help: <mailto:linux-input+help@vger.kernel.org>
List-Subscribe: <mailto:linux-input+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-input+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-input+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261203021005.1106826-1-svv@google.com> <20261203021005.1106826-2-svv@google.com>
In-Reply-To: <20261203021005.1106826-2-svv@google.com>
From: Jason Gerecke <killertofu@gmail.com>
Date: Tue, 8 Dec 2026 14:11:09 -0800
X-Gm-Features: Aa3M54pXHeZf_pNzNN6OgLV5Gx1k_Qh2e4Qjh7a7e-cezrZw8c5OUp1XWe6-4u8
Message-ID: <CANRwn3RsJ8OiRFCUm8ZEOXhiU5WhNfG_b2Cjt8rLG0S500bzuQ@mail.gmail.com>
Subject: Re: [PATCH v3 1/3] Input: add ABS_TWIST event code
To: Siarhei Vishniakou <svv@google.com>
Cc: Dmitry Torokhov <dmitry.torokhov@gmail.com>, Jiri Kosina <jikos@kernel.org>, 
	Benjamin Tissoires <bentiss@kernel.org>, Ping Cheng <ping.cheng@wacom.com>, 
	Jason Gerecke <jason.gerecke@wacom.com>, Peter Hutterer <peter.hutterer@who-t.net>, 
	Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
	Randy Dunlap <rdunlap@infradead.org>, Henrik Rydberg <rydberg@bitmath.org>, linux-input@vger.kernel.org, 
	linux-doc@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 2, 2026 at 6:10=E2=80=AFPM Siarhei Vishniakou <svv@google.com> =
wrote:
>
> Some styli can report the rotation along their long ("barrel") axis.
> This is typically referred to as "twist".
>
> Unlike ABS_MT_ORIENTATION (which describes the 2D alignment of the
> contact ellipse on the surface, analogous to stylus azimuth/tilt
> projected onto the surface), twist captures the roll of a tool around
> its own longitudinal axis independently of tilt or azimuth.
>
> In the HID usage pages, twist is already supported as HID_DG_TWIST
> (0x000d0041). However, this usage is not reported to userspace via the
> evdev interface today, since there is no MSC_SCAN equivalent for axes.
>
> Peripheral OEMs get around this today by mapping this axis to other axes
> like ABS_Z or ABS_RZ. This is not a valid way to report twist.
>
> As a result, userspace programs that would like to support twist must
> account for the various ways specific OEMs map this, since there is no
> generic axis for this.
>
> Unify this behaviour by introducing a new axis, ABS_TWIST (0x1d). This
> axis applies to single-pointer devices (such as styli), as opposed to
> per-slot multi-touch devices (which would use an ABS_MT_* axis).
>
> Document ABS_TWIST in event-codes.rst with its value semantics:
> clockwise-increasing when viewed down the tool's major axis toward the
> surface, 0 aligned toward the top (-Y, north) of the interaction surface
> matching HID_DG_TWIST, non-negative or signed ranges (with optional
> units/radian resolution for full-revolution devices and required
> units/radian resolution for devices with a restricted angular range).
>
> Signed-off-by: Siarhei Vishniakou <svv@google.com>
> Acked-by: Peter Hutterer <peter.hutterer@who-t.net>
> ---
> Changes since v2:
> - Clarified event-codes.rst on how to handle restricted angular ranges
>   (Jason), and noted that asymmetric ranges are acceptable.
> - Updated commit message to match the clarified documentation.
> - Kept Peter Hutterer's Acked-by from v2.
>

This updated definition seems reasonable:

Acked-by: Jason Gerecke <jason.gerecke@wacom.com>

Jason (she/they)
---
Now instead of four in the eights place /
you=E2=80=99ve got three, =E2=80=98Cause you added one  /
(That is to say, eight) to the two,     /
But you can=E2=80=99t take seven from three,    /
So you look at the sixty-fours....

> Changes since v1:
> - Moved ABS_TWIST directly below ABS_SND_PROFILE in event-codes.rst
>   (Dmitry).
> - Expanded event-codes.rst documentation with precise value semantics:
>   clockwise-increasing direction viewed down the barrel toward the
>   surface, 0 aligned toward the top (-Y, north) of the surface,
>   non-negative [0, 360) and signed [-180, 180) ranges, wraparound
>   behavior, and distinction from ABS_MT_ORIENTATION (Dmitry).
>
>  Documentation/input/event-codes.rst    | 26 ++++++++++++++++++++++++++
>  drivers/hid/hid-debug.c                |  1 +
>  include/uapi/linux/input-event-codes.h |  1 +
>  3 files changed, 28 insertions(+)
>
> diff --git a/Documentation/input/event-codes.rst b/Documentation/input/ev=
ent-codes.rst
> index 77a6c9b3956d..478a38ca7c4b 100644
> --- a/Documentation/input/event-codes.rst
> +++ b/Documentation/input/event-codes.rst
> @@ -247,6 +247,32 @@ A few EV_ABS codes have special meanings:
>      An event is emitted only when the selected profile changes,
>      indicating the newly selected profile value.
>
> +* ABS_TWIST:
> +
> +  - Used to describe the rotation of a tool (such as a stylus) around it=
s own
> +    major (barrel) axis. Unlike ABS_MT_ORIENTATION (which describes the =
2D
> +    orientation of a contact ellipse on the surface), ABS_TWIST reports =
the
> +    tool's roll around its longitudinal axis independently of tilt or az=
imuth.
> +  - Values increase for clockwise rotation and decrease for counter-cloc=
kwise
> +    rotation when viewed looking down the tool's major axis toward the
> +    interaction surface (e.g., from the eraser end of a stylus toward th=
e tip).
> +  - A value of 0 corresponds to the tool's neutral reference orientation=
 (e.g.,
> +    its primary barrel button or flat edge) facing toward the top (-Y, n=
orth)
> +    of the interaction surface.
> +  - The [minimum, maximum] range in struct input_absinfo may be non-nega=
tive or
> +    signed (symmetry around the neutral 0 position is not required). If
> +    resolution is non-zero, it is specified in units/radian.
> +  - For devices supporting a full revolution, the [minimum, maximum] ran=
ge
> +    spans one full revolution (typically covering [0, 360) degrees for
> +    non-negative ranges or [-180, 180) degrees for signed ranges). Resol=
ution
> +    is optional: drivers should set it in units/radian when known, or le=
ave it
> +    as 0, in which case userspace may assume the full [minimum, maximum]=
 range
> +    represents one full revolution.
> +  - For devices supporting only a restricted angular range, the
> +    [minimum, maximum] range covers the supported subset of angles. Reso=
lution
> +    is required: drivers must set a non-zero resolution in units/radian =
so
> +    userspace can convert reported values into physical angles.
> +
>  * ABS_MT_<name>:
>
>    - Used to describe multitouch input events. Please see
> diff --git a/drivers/hid/hid-debug.c b/drivers/hid/hid-debug.c
> index f44e6e708404..2e9ff8a3b2cf 100644
> --- a/drivers/hid/hid-debug.c
> +++ b/drivers/hid/hid-debug.c
> @@ -3518,6 +3518,7 @@ static const char *absolutes[ABS_CNT] =3D {
>         [ABS_HAT3Y] =3D "Hat 3Y",         [ABS_PRESSURE] =3D "Pressure",
>         [ABS_DISTANCE] =3D "Distance",    [ABS_TILT_X] =3D "XTilt",
>         [ABS_TILT_Y] =3D "YTilt",         [ABS_TOOL_WIDTH] =3D "ToolWidth=
",
> +       [ABS_TWIST] =3D "Twist",
>         [ABS_VOLUME] =3D "Volume",        [ABS_PROFILE] =3D "Profile",
>         [ABS_SND_PROFILE] =3D "SoundProfile",
>         [ABS_MISC] =3D "Misc",
> diff --git a/include/uapi/linux/input-event-codes.h b/include/uapi/linux/=
input-event-codes.h
> index 4217950e5d16..d4ed115fdeca 100644
> --- a/include/uapi/linux/input-event-codes.h
> +++ b/include/uapi/linux/input-event-codes.h
> @@ -892,6 +892,7 @@
>  #define ABS_TILT_X             0x1a
>  #define ABS_TILT_Y             0x1b
>  #define ABS_TOOL_WIDTH         0x1c
> +#define ABS_TWIST              0x1d
>
>  #define ABS_VOLUME             0x20
>  #define ABS_PROFILE            0x21
> --
> 2.56.1.911.g883d8bcb20-goog
>
