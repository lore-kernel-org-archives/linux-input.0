Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.219.43
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796080699;
	b=yj7uFYn6ACi3sMo4zwW2X6B01hk/1fT9mFz1zJRCxQuO504U+cpCWL4BTHt8lgL34jHi
	 Rg1KwIIijnEJbW97R0HgEMWVIVRvPQSx8swe2kalTuu12EVAxiX73at6bAxbGrcX3NdGN
	 Pv0k/p3Wg6pMZkoSVsxpOkaC4VlaL+/aJI+w1uvXfBeACEebtZGqfvfSaFn/HWu4HdS+r
	 GnRgbuQh07C68K3orFjAwYxvGbUyHRWojcJeTnpuZMyUiK6qgcqh5d0t3jTCrDF16fvxg
	 EG5jeotLioZ3aRgr+5gzGyeMQI9rbIhr14wg6OvRnUruCnh5nx6gaLQZjR22/wAiPNw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796080699;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=OC0XOfm695l3JVwSjpkrwMc2XnDugH5HchVsBkHbWJs=;
	b=G0c8n9bGK++Qz8uHPSSh22FBvCT5Sy/vmg0SAweT35shzNkb+T2Ovng8Ki4KETS67D2x
	 sTfzvfDCXtIgSTNTNtUZAuw1gqqMmJ3U6R8lTlv2plgAKbR58ZsljyN7EH5rC7XYEwcgo
	 2CMg4GgZwL8DMzufXrVRDosldgrb3Q9Y9+bgR48m39KSo0wyyMpYRMd2UskVAalzEQ5nD
	 M4/O25y4aNwAB8jkaN1yTBSLiZE0xCa1qOiLQscPA8TWWSJsP7iW0K0MGzXFyNfsyrS9R
	 WpBIvtazfA9CHpz8uxEkrJpSYqNAWTUiFdm+ejKijW5Z2IkuVJS9BLEp/TfaFcU5ZXg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="At2Y/t98";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.219.43
Received: from mail-qv1-f43.google.com (mail-qv1-f43.google.com [209.85.219.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 45E95606A333
	for <linux-input@vger.kernel.org>; Mon, 30 Nov 2026 23:18:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 45E95606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=At2Y/t98
Received: by mail-qv1-f43.google.com with SMTP id 6a1803df08f44-91c1f548f87so143215756d6.2
        for <linux-input@vger.kernel.org>; Mon, 30 Nov 2026 15:18:18 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796080697; cv=none;
        d=google.com; s=arc-20260327;
        b=W0aacdHoSWRhNpbqrwcY4VcgAYG3f/6cmCS0xXW5LCafmcEs/l+zgyc9Otc0Ylte6K
         h8rwkgVo8J8AFoNwf7cP5vKiVqFN0DM47Pg+KkldGAsuPTMLVCfzS9ATpZMmkhzplPtV
         HX/ZwkdM0GTYD5rnYKgM+XAIvi23CdGzF07q+vNuys9hil6jfAXCoL0Ug540/IT4Q/Si
         OgO9Vhn/mVb40TMG+z9MfQdSldMQe+gEr84IfZL8rxgj2IUP0yAfF1iTewTkuLpumBBm
         kqnUSl8tCzoMVgWeBx8RrrL/5v8//PzI63SRSucTE75LMVAWGEUiHR6U8su3suPxqy+p
         pV+g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=OC0XOfm695l3JVwSjpkrwMc2XnDugH5HchVsBkHbWJs=;
        fh=+K4VftzKLIIgRVIemFjudwXYD7rUYbETMIW03jm7DjA=;
        b=kGXsCxHI7zmc8u5FH0tYdmZSCmtIulhDwiaLC8vIAlJBUntS3EspOtL1Vpmgu1eU4r
         zo+iyhhDyGjSWj0SILxJ7yzuG6BNzDpbN0SfjLT33T/AkhrCXh2/uvFcrGCChgu07FE0
         GVKYehDzwuvU3QvypzRL31ylCpPCRHYaaaJoqwPUs+kXMz1zhjAKEbbG2hBeDVCHU3Ge
         jlw6loQpDdQTiodRzkW602sNTJLq6mBS5TAvnAuJfR7IhzFRzG6ccAfwx9Ot7VBAelbH
         qbgLTKCSenF305qgBvm5G3kqlDWkG7PVc9W7Q6OvTUdoNYQKJX1XyVI3Tr5XqZuq6VVY
         d4LQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796080697; x=1796685497; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=OC0XOfm695l3JVwSjpkrwMc2XnDugH5HchVsBkHbWJs=;
        b=At2Y/t98YEiZpgIBiFk3q3RH29a+B6d3xrBfIQaVFb54qNPTXA24RPmx5cU6wWQdni
         h02NL/Jw1DQ16RZAYsMKQHi3ESM/t0OkknerpXJi3uo1pf8Auz/4V/+vSuOQ9uInBMu3
         ZZXqwjkymeE2pseukOIA+3IOjO2C/Np2Pp/0M/rIEtATFSvU+EYaD3wFwSuVmS4gUvN9
         qhhLz2guoSkiarh+ze3vwO9IHTeGAPQLWxVeq4dBysYDfw2c3KpKsBYGenFZ2EjVxRep
         /Y2JkD7QM6OwCRo/SHU9W6cD/D7TwKjICQWOYADZNdtpr67ZXtcxaiBSh3j8BU2N0u11
         eiew==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796080697; x=1796685497;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=OC0XOfm695l3JVwSjpkrwMc2XnDugH5HchVsBkHbWJs=;
        b=IDOjRKEPGP+tAS9gvHjYLzdj1kVckxiE2P7JXxbr+ACSdqc56/CcY6b3z2ZjAoOjHa
         uXbnF6v/0XFyNFYQ1WaAnmaFQ1x0ut03UR6bEW6CtC4/l6m7tUqOcMgbQXHRlp4Mj9LK
         31f2es1IIXjyu3qxY4H6x+R+ubuegzcGraFBup3EjssLxh314CmgYKu/2F09Jgjr1rCX
         /u52yg9RLiwYh6HMn9VtbKDj7zra/HHpKrGtZGn9ZbkKcFz4zbnL77bvGTwC2zAsQv8l
         yKbW2YqpDpr0hMve0kN36J+wbo9pTM+vPrDD3aB3aqdi8qu5kCesK1NfiRlGHSgbg0Cg
         ZBug==
X-Forwarded-Encrypted: i=1; AL+hErEecHeqh6AlFL9JIotX3322hKasrcPliZZ8R1k40VTJYKGW4Rlhpo5MqafkzGb45Qm3a63ZwGe9/wtg8g==@vger.kernel.org
X-Gm-Message-State: APuU4Z8ZUV/dBeaZ8a4Z/B9iSMEvxFkmmk5IfgiF+ijVC8xZqJub8uUY
	lYc++kUNJprGGfyfYSaajE7hVlIG+kV3rHzKftD4947pnUw5UejOH0KRHlEVXbZidz4KQA5zxsj
	JcO0e8u+2DFbj6Z/TiyB2jPhRUROUK8U=
X-Gm-Gg: AZFdTZfqpT2BQJ3e+pwraVPHDNKb4zlB79DykQZaPSuu4SY/MI6E/DZR1RDCXOy+NJ9
	/zaq6vi+g2h7vk5nOGMAHNu8b3aRCn8VkwNAbfH+WvGgd1WVMykqezybvywg8qqrcpKBsoyj3BY
	M5f/LDU6GETOHp4hb0TNLD+UHVv4Asi8/MR7B90hiWiXSeI96i4Tg5zcd/+o0su/x9kvrfxl6LE
	sX45MwpJvetiolRICg1yvAz/rzSnW/pEn0Jd/Fg4EmVW/F3VgnUvBMFUM37NzBfkZE2onI1FAEe
	jBN4tdas1Y6PauglstZSaHwozFMJuU67eswPzh/+fmwxqT/Pg6h627QmdwrpTxBSTdOtMENkGCS
	hmSumDaZwvaPTif7OQ8E+wIbCYtnVH4u4UwFL
X-Received: by 2002:a05:6214:21cd:b0:91f:289:5ea7 with SMTP id
 6a1803df08f44-921349daf4bmr681345136d6.5.1796080697094; Mon, 30 Nov 2026
 15:18:17 -0800 (PST)
X-Mailing-List: linux-input@vger.kernel.org
List-Id: <linux-input.vger.kernel.org>
List-Post: <mailto:linux-input@vger.kernel.org>
List-Help: <mailto:linux-input+help@vger.kernel.org>
List-Subscribe: <mailto:linux-input+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-input+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-input+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261126024337.4168845-1-svv@google.com> <20261126024337.4168845-2-svv@google.com>
In-Reply-To: <20261126024337.4168845-2-svv@google.com>
From: Jason Gerecke <killertofu@gmail.com>
Date: Mon, 30 Nov 2026 15:18:05 -0800
X-Gm-Features: Aa3M54pPJu481EhMotLOQxh4wBrjvQFhydC4xQ4N3L_fXBmLR2QMVAxHG5IIBrs
Message-ID: <CANRwn3S9GxR_qqtjsPHkTkypqwuw5NtD3M80aBN8g1ku0ex=0w@mail.gmail.com>
Subject: Re: [PATCH v2 1/3] Input: add ABS_TWIST event code
To: Siarhei Vishniakou <svv@google.com>
Cc: Dmitry Torokhov <dmitry.torokhov@gmail.com>, Jiri Kosina <jikos@kernel.org>, 
	Benjamin Tissoires <bentiss@kernel.org>, Ping Cheng <ping.cheng@wacom.com>, 
	Jason Gerecke <jason.gerecke@wacom.com>, Jonathan Corbet <corbet@lwn.net>, 
	Shuah Khan <skhan@linuxfoundation.org>, Randy Dunlap <rdunlap@infradead.org>, 
	Henrik Rydberg <rydberg@bitmath.org>, linux-input@vger.kernel.org, 
	linux-doc@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Nov 25, 2026 at 6:43=E2=80=AFPM Siarhei Vishniakou <svv@google.com>=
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
> matching HID_DG_TWIST, supporting either non-negative [0, maximum] or
> signed [minimum, maximum] full-revolution ranges, and resolution in
> units/radian.
>
> Signed-off-by: Siarhei Vishniakou <svv@google.com>
> ---
> Changes since v1:
> - Moved ABS_TWIST directly below ABS_SND_PROFILE in event-codes.rst
>   (Dmitry).
> - Expanded event-codes.rst documentation with precise value semantics:
>   clockwise-increasing direction viewed down the barrel toward the
>   surface, 0 aligned toward the top (-Y, north) of the surface,
>   non-negative [0, 360) and signed [-180, 180) ranges, wraparound
>   behavior, and distinction from ABS_MT_ORIENTATION (Dmitry).
>
>  Documentation/input/event-codes.rst    | 23 +++++++++++++++++++++++
>  drivers/hid/hid-debug.c                |  1 +
>  include/uapi/linux/input-event-codes.h |  1 +
>  3 files changed, 25 insertions(+)
>
> diff --git a/Documentation/input/event-codes.rst b/Documentation/input/ev=
ent-codes.rst
> index 77a6c9b3956d..4f03dcacbd55 100644
> --- a/Documentation/input/event-codes.rst
> +++ b/Documentation/input/event-codes.rst
> @@ -247,6 +247,29 @@ A few EV_ABS codes have special meanings:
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
> +  - The range reported in struct input_absinfo may be either non-negativ=
e or
> +    signed. A non-negative range ([0, maximum]) covers [0, 360) degrees.
> +    A signed range ([minimum, maximum]) is centered at 0 and covers
> +    [-180, 180) degrees.

Probably nit-picking but It might make sense to explicitly state that
the physical ranges [0, 360) and [-180, 180) only apply for hardware
without a restricted angular range to better dovetail with the next
statement.

Jason (she/they)
---
Now instead of four in the eights place /
you=E2=80=99ve got three, =E2=80=98Cause you added one  /
(That is to say, eight) to the two,     /
But you can=E2=80=99t take seven from three,    /
So you look at the sixty-fours....

> +  - Unless the hardware only supports a restricted angular range, the
> +    [minimum, maximum] range spans one full revolution and wraps between
> +    maximum and minimum.
> +  - If the resolution is non-zero, the twist data is in units/radian. If=
 the
> +    resolution is zero, userspace may assume the full [minimum, maximum]=
 range
> +    represents one full revolution.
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
