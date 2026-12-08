Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.51
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796747899;
	b=QXEsrK0LG5BrGWgpTSs5jf4Kkj/8uibOdzf9uIs1Z9bZ2LWm4ylEqBZsJQwLhtZdybH3
	 Mbk5B+d6/76+eUYiAvROmBFNWFhlzgpnG03syyNG+zEwfJqFaGIeYvDOR/TeEBT2FraXg
	 tQCcAXfx8nBbmpjlKW5GgGLyGDYFNSP7obxIbSSARxShZOuM15BchXrIi+8j0v/wqxzPN
	 H7aJITz7U7r83kDxeLXBAVY//fXowr6WRW20UE5jkqX9HbeLDpBlV0Di0R1xTYezwBJXY
	 yqg7ixcyuIYt97pT5IUOykCMKGvVs2ne24XWO26XnqhZvbc/rgvHd0d8hbKMJeTudUw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796747899;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=XJeziKKkeBCv7K8MD/F5euS1CV2BZMa7PR9V3iChFFQ=;
	b=0nFQcZ4u6LtfwMur1yDHeFmtySXoP6x8NXlo2r1wzKwuSZxO3yWahMqwONlVMSgX9iV9
	 ToibpkzFdkm21Ow0yFhfxKVTAvwlGDPc7J8VK43RnfiEQnmtZqHixZQSxw4CpWBfex7LY
	 +K54DtE0u3BsoQ1guIPQChQ/GzfxsvSLHchO9+3VB9DGe1HLiIyYc7F7cfpU3R2epWFdL
	 nnGshby7kMXLq5hijljQnYJz/zxernIay9FiAplFsq4DG3yi/hyONbVyWH3f16yr+jDP5
	 CRJlR8BZNYYOY+tOeWznCn+2jBXszjSFPqpKz221IpFwEE4oa12wRBgaVBkH/K9xBZg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YcWp4Qai;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.51
Received: from mail-dl1-f51.google.com (mail-dl1-f51.google.com [74.125.82.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E38FA606A31D
	for <linux-input@vger.kernel.org>; Tue,  8 Dec 2026 16:38:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E38FA606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YcWp4Qai
Received: by mail-dl1-f51.google.com with SMTP id a92af1059eb24-1b5d5fdefe2so5432380c88.1
        for <linux-input@vger.kernel.org>; Tue, 08 Dec 2026 08:38:18 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796747898; cv=none;
        d=google.com; s=arc-20260327;
        b=CgPTyNcQS9CxiQBnGrePHviAF6mWPwOM1tSv0NtfNK4eYkeSjmWhyW9e5Izz1833IH
         T1NZG+FixcK0ULz4DU9gZQVN6MYHOre1uWnkU5rS74lgna8LIqRZVoAuFuVymqUsCE9m
         3viVflVItaMiwCa9/vcYFx6830MDMMKrjK+GFlrnG1+r2ghCAAwQ8ppL4fiI+/Q7B6oU
         wNcWpwUG7In5GE8Ysm+2A3t7bEVl7O4V40T3AWBDlVCd1xbH+UgY/KCTzcxQbWGy485u
         xeEukB0TpkDjeDk3HRjQXIpeNp53T2JEF3MAKh/gpr8B41s/LjtQuTP1bCU4NWtWVTXi
         Eydw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=XJeziKKkeBCv7K8MD/F5euS1CV2BZMa7PR9V3iChFFQ=;
        fh=oW7oKIHI6oWrSSzDGMvsB0h8dmH6IfsE/8q2raayc3U=;
        b=aC4Za8V9brKaKvZlNcvv3M3Dktw+JEwVf/ZD/9SZithXg/yNq85Ovcc9XoEC8AYnz/
         D7qsy63OHEmYv5+DbLrIZtpa9Ek0Zc96C01/jgSHn4QL3ECP521HmKFKYkIJUobxQYii
         bnW4e2Rxtk9KUhI1+77S0LwktCqG2+9tnDobBYRgrbW7VBPtc2XZ7n7ehG7oOYvweGBo
         R53SdFimFJ+qEGfLLK8ZxjWoqGSqQzc2VivyHKEUp0U08bYFA4nhxjximKlOC/J8Kf7V
         JEMJ1Z51oVNEnGP+34HEgy21ytcu3r44W+aLIAXw9ymciXWNbzqkQU7Oz3YjZt7R86t4
         FYzg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796747898; x=1797352698; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=XJeziKKkeBCv7K8MD/F5euS1CV2BZMa7PR9V3iChFFQ=;
        b=YcWp4Qai0Zfonl6E+Lp6b37jX7khylrQCn0SsRhq1vpCxJrJdmpLHPZ690h3L19SyO
         Lr31T8dyqiRjLyW15UvbZ4lRlYn+fx4j8ji9FfaAuzkCdKWFhXSg5Mdce3LKR7olB70I
         v2d/Gou1rrQ5qnBbqP4Se1y8AO9NvOvMMSqkL71xHiLwKSYl+N4ds+qfTLuZLYkD6mm/
         SLfA3ias3oSbF3xl2O0F5eY8s9LwMVQaFOm//4TPUfEfA9VVny1/nDXoUs5eY3HLp+AM
         fy8UgCA/wWgCbRMcpfL0nFyuV/QP0+ITVNneTkHWsO6GxmUN+nnN/j5bS0CYVNUes8Vy
         bktA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796747898; x=1797352698;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=XJeziKKkeBCv7K8MD/F5euS1CV2BZMa7PR9V3iChFFQ=;
        b=tbNXNCGlNS+hlG7KD4FC3+2KbqcxcmqB0VwN8uUTp0NI7uqj4/mN6FXv9FA6BZ3+g+
         UG0K9r8IoGM9OHOEOaa2KitC/por7bnAA8mlyXPBoDYYsZhwgqrM+nSlTiQ9KerRCvBq
         QG4NBtvHVhg+CcqwqH++1n/hHqj5TWFUGSGjBp82RD7YH3sKIl2reUVsrzpin9zZPjaQ
         gCdFzyK3Eo8ychQPiTKgNs0KAW/zJIaboyobErobBPPAYqnlPGuIlOuCy3pl5qbmRaPW
         U6Io4rJaRwd/wrqMM2/5VGh8MOdI3lKjlAqce7lW/TiLUzWyZKJM77hujSMrKRsN1vos
         Xc3Q==
X-Forwarded-Encrypted: i=1; AL+hErHPtb63UuFKFnTLtMH51LPNPlMNVWF9PuAt60wQlEyP7640nel7U2G/e2sbI6Z6aKNbpRydnVtnQkzVSQ==@vger.kernel.org
X-Gm-Message-State: APuU4Z8Jh6KBGBs8Ltn+zIzOo3JyKUf9DwyXgmicHL5Lic+YIF6ApfDS
	GcwDI9gZlFH1UWDxqM1xy2G8ryZuveKYY3oW2fVFBjfeVnGu1nPP26CDgCqW3RNhK8aYow75HQI
	UCf8NKIYFQBopX/PZ0tQh6gSm5sJKz7P9MXVFAfI=
X-Gm-Gg: AZFdTZeicpFvubXu/pQclRo8So1Dqa3Fx+MJ6YXbbY3nZOv/vHQ4hlGhoN+SQC+EW1D
	8t6iYSW99x3DX3t0jSMlxOor5ALgQyazZf7qa3ou5ACJPkuCTVmx2HHjtSlxYYs8s8/Ta0c7PtK
	aAqmDAmwOHiYGqisEzyiolX5xI+7TSK2rYqCYQF3lJOIvqxnG70oe3aMqTlGR0w+dZYcgKN60mY
	aNzWx9sDNJz6GbpDsb8I82phOiHu9sWLbXrummUq8bwC5EdQ0KCxj92/fnyJRT3xQ4M10tpOJAN
	fTVA0vKOck7qy1agJMwjIfuj7UTcSWp2ZNUpj3/jL1uMIsPfJPqkOHl1mNWrGEETKM/OeGi4ZAW
	VhGP2SuzpjqOHP8Tj9hiU7KG8uC0AB47DpL5uktOhMR00YOVh9Nehv2jR8KyB4m/0lJoH1Uz2uy
	hefZY6ByoMzw1PmxBnPM7tJd+FY+F8
X-Received: by 2002:a05:7022:ea47:20b0:1b5:f642:c9ac with SMTP id
 a92af1059eb24-1b5f642cad8mr2480092c88.19.1796747897757; Tue, 08 Dec 2026
 08:38:17 -0800 (PST)
X-Mailing-List: linux-input@vger.kernel.org
List-Id: <linux-input.vger.kernel.org>
List-Post: <mailto:linux-input@vger.kernel.org>
List-Help: <mailto:linux-input+help@vger.kernel.org>
List-Subscribe: <mailto:linux-input+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-input+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-input+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261208161359.97848-1-faludibenedek@proton.me>
In-Reply-To: <20261208161359.97848-1-faludibenedek@proton.me>
From: Sriman Achanta <srimanachanta@gmail.com>
Date: Tue, 8 Dec 2026 11:38:06 -0500
X-Gm-Features: Aa3M54pvNpjTGrdYl1mtCg-w8r6MqYPmTTSsF3dv9sKUVbcJJg5SWvwnKX0DXk8
Message-ID: <CABMjph9Cvw99WHeGkaHC1O0ucpr6gHkTUf=mMAfuYi2Hix1gRQ@mail.gmail.com>
Subject: Re: [PATCH] HID: steelseries: Fix battery reading on Arctis Nova 5X
To: Benedek Faludi <faludibenedek@proton.me>
Cc: jikos@kernel.org, bentiss@kernel.org, linux-input@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Good catch, I'm looking over my notes and your understanding is correct.

Applying those offsets in steelseries_arctis_nova_parse_status() would
regress the Nova 7 Gen 2 and 2026-refresh models that share that
parser. Their 0xb0 replies carry battery percentage at data[2] and
charging status at data[3]. Give the Nova 5X (0x2253) its own
device_info entry and parser as we currently do with the Nova 7 and
older non-Nova devices.

Best,
Sriman Achanta

On Tue, Dec 8, 2026 at 11:14=E2=80=AFAM Benedek Faludi <faludibenedek@proto=
n.me> wrote:
>
> The battery reading on the Arctis Nova 5X may incorrectly report 2% or 3%=
.
>
> This is caused by reading the battery capacity from the wrong byte in
> the full status packet. Read the battery capacity from the fourth byte
> (data[3]) and the charging state from the fifth byte (data[4]) instead.
>
> Additionally, only update the battery information when
> sd->headset_connected is true. Before the headset is connected, the
> status packet may contain inaccurate information, causing the driver to
> report 0%.
>
> Fixes: 83e70ced0d16 ("HID: steelseries: Add support for Arctis Nova 5X an=
d Nova 7 families")
>
> Signed-off-by: Benedek Faludi <faludibenedek@proton.me>
> ---
>  drivers/hid/hid-steelseries-arctis.c | 8 +++++---
>  1 file changed, 5 insertions(+), 3 deletions(-)
>
> diff --git a/drivers/hid/hid-steelseries-arctis.c b/drivers/hid/hid-steel=
series-arctis.c
> index df61fa33d4c6..51fb5912d798 100644
> --- a/drivers/hid/hid-steelseries-arctis.c
> +++ b/drivers/hid/hid-steelseries-arctis.c
> @@ -211,11
> +211,13 @@ static void steelseries_arctis_nova_parse_status(struct steels=
eries_device *sd,
>
>         switch (data[0]) {
>         case 0xb0:
> -               if (size < 4)
> +               if (size < 5)
>                         return;
>                 sd->headset_connected =3D (data[1] =3D=3D 0x03);
> -               sd->battery_capacity =3D data[2];
> -               sd->battery_charging =3D (data[3] =3D=3D 0x01);
> +               if (sd->headset_connected) {
> +                       sd->battery_capacity =3D data[3];
> +                       sd->battery_charging =3D (data[4] =3D=3D 0x01);
> +               }
>                 break;
>         case 0xb7:
>                 sd->battery_capacity =3D data[1];
> --
> 2.56.1
>
