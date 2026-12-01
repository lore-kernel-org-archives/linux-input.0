Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.219.54
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796083921;
	b=hgOaTPJE4zSuMZSoqSfaJsVX3fxobHJVPOGSoH7XstW88F046LClZ1UVQAgprVj1c9H8
	 6b6Yb8H3uStYaE9u1+vcmMpLCbrnGUenho0fSHHGp6TjsfRWbQJC+BatHxA5hX1Yz6G7b
	 xgviefHySlTQ2m63qLzKnMSOU0GK6NiugjW3S5Bsa7t8HUwis7ZUg3hvzxqn3kJzKNZvY
	 3vmPrquojTdy7mUWqD7ShLYx2N/Qn0E6ZKryJst8IlHipCrJMkalLBVlghpdERLAm1f4m
	 AB0qaCOeT7eLBwM3vvkhF0n9NZwGTJ9ElHQjBe4ICV3DOfmrJfI8Vti4zpOqpQ0i/bw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796083921;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=jHMCo5zK1G0FFSR/2oUeeI6mb5Q4sA71FnCb8Fa7cdQ=;
	b=XTpkqF8XEP0c3MiDbCSR7dJhfMxGol6YrylyP0kp+nBJrs6SXH0/aGGjwU+qj2h8vl1o
	 vjbE5PCY4rCLGrgvqIDaiN0PQsdvNNV4LflL6l6ItDXsHXJDnxyu2qNRVk86UwmeErTyO
	 kTtPbeEnmCXPygOnQfTCgt0BRFiVX/cTJw6YOUqEh15EnDVyRj6wsqjVSInGw1IQIYTCe
	 VpRCGbkkH/NsVCwyXqHoKwtnGIFdUVvlmFsPHk1hceyhtkYXpbijFHjo+YH4k6LU7BMF/
	 HaelCEuPwNVmlG75Ge85F/C2UmeaggCGzgFNgcnNb1PKq777tIpf0r/LIRWIV5Oao5g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jNwsxDXc;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.219.54
Received: from mail-qv1-f54.google.com (mail-qv1-f54.google.com [209.85.219.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D852E606A31A
	for <linux-input@vger.kernel.org>; Tue,  1 Dec 2026 00:12:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D852E606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jNwsxDXc
Received: by mail-qv1-f54.google.com with SMTP id 6a1803df08f44-9217800e7f3so57573896d6.0
        for <linux-input@vger.kernel.org>; Mon, 30 Nov 2026 16:12:00 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796083920; cv=none;
        d=google.com; s=arc-20260327;
        b=Ch/szvKXbo0IdpLLl73/V5Ae6837QuaATG/o/kPeJ8aE5pY8kIUBJhIrnNYF87pNPV
         PoDz6rH8lgJ+bKh1uQzusmpj/ST5MEynX/ESXnjiOdll0lE0skaKDMGRP2TuKZ0Jf5P8
         1z38HdIxm7wlNcK2126G0i+TxyRZwXrOb5lCbLddnlB22NdEG4Ce0txBkDckmZV/o6w2
         Ii7W8HsKKJ+4BCx3PSVcZ94w0kmYXx6SUNkapAnReISbQtwlxxwV7x9pOuLi4o+LS5WQ
         VexClv1ddx0lXS1jDqw2gfxpzzUDzWqiiF5pJ+z7CrY3+ZEb44Web/z14bPb/Fzz9x/F
         qoRQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=jHMCo5zK1G0FFSR/2oUeeI6mb5Q4sA71FnCb8Fa7cdQ=;
        fh=SlteUcHECvBJNKu/4B3N0qMAIu1Qec8TXufAo4pbgrE=;
        b=mF9/V/vXWfNr5PWIQP2TeOuVSrjXJEwrqbJqSw5k8wu60HywAJCYuMbrvkaMmTUOnu
         5/FPye68Fht2kDX4jAsesLS9oMpkx9KVqC5ajRIMCAAsv4eZNtS6o7faWWmWJSV5Cg2J
         v02J5yqRD/OWA6zBi9dmK3/ddcgjVS56yURQ+v8dAkvqX9uy0uYttWUexGIDM7hDt3Yy
         NuwTKBc5KqzD54sbCc0cK9RqbNjF/xeXnT2gbPtvB6hURXKHB/2hX1wlHE9kBBrrE4nd
         SaNwiGbKfHZFQ/C15vHUMddxttV48aQpUx+wVrMQYxh2rEO+OZd2+vC6wsF0QshPyWlS
         AhiQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796083920; x=1796688720; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=jHMCo5zK1G0FFSR/2oUeeI6mb5Q4sA71FnCb8Fa7cdQ=;
        b=jNwsxDXchOLJHYK+rnTUL9+iHzmMsfvNvbxraZC+w9syZwmPE3YxDAmNRCv1GLjs6e
         cxqfX5lRjsSZSiQkETCQ/tuNkRYDKhrf+CZBdXlYTHaPNdS9cHLMijPTTc2TYnDZcWMI
         MVRhioCJ9Q37zifGgEF3wCVZWz+811jNER9a/KJMp/zWa6k8WbbS3UJNhHDZUvltepHv
         AD/1vU2uaTvwqlSPvDqS3jCLOD+pamQluC5BQzoXvfpHDZwtutJUNiNYMFvl9Qnf7qgF
         +JkrxN5LEwMHO3PAwI1eVziv+j9dIrqfx6gxzfyShXSgQE/3MRoUFR1IwU2lli8C8si4
         l7AA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796083920; x=1796688720;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=jHMCo5zK1G0FFSR/2oUeeI6mb5Q4sA71FnCb8Fa7cdQ=;
        b=xGF+nujhqZ+E3bFO+0Rsi3WwoBfKrp0yia3WL/ZZmykRYDGYqQiNznOKQk3rfl3Hqw
         fHyn1isZCaMyevI6fBItyXsm/yACpxZZXJsDkqOWw+pd9NCDAXqzqE9ABp5ia12evylO
         yfFEs3f8QeOu074ECgFTg9B/GUHyXAYZNpvjJJjcZd8/nz6joxbEWywYMmkTRjhbYBN7
         BFMR6RByBD1KkKqUBzbowF3BFPv0ILcZquGuRkZW2p8durrffxmbj0SlO+K0u+vg4YMW
         geSPkhUsDMZPzADJ9rLtLWmWVxg0tGjKtwS+3o5Hv1sx9vsFlyteTFiDBTDCQTK1sjAU
         OyRw==
X-Forwarded-Encrypted: i=1; AL+hErG5tUa5J5OnWvufYtCTsuzowrvD8M0hFFC2tk6MvlzqDin4OasK7lNQ71YJB5M6bL352NTt2mRf2ZT8dQ==@vger.kernel.org
X-Gm-Message-State: APuU4Z/gKFbIT5mi+5zyejb+nap2rRSOertqjGa+Safx1dD4lY2J/IhD
	4Nw/ir/GERcP/GREhk47NqX2rK/i2hROX2eBHBkztZy/YlHkYJK4LxQOxHslYd45Sbt7iXVc4fD
	Gru0dMB2WDa3p7nJpyUKV4aw/V0DD3SE=
X-Gm-Gg: AZFdTZf7w5YaVx6TLJkO3U5Yg2JzCtgwfHLIafZrN/2fWzc/qmYyc7oRQAwvWqho1fA
	xA6kVIo7Pcul9ezkKQ7KqUrXYx21r6XhQFSyytsVhrf1+IaYAzFJH1KyhfzXrqgMp5CiSpbH7CU
	xceBt47Q6dTp/ZFossZqKiMJYSxIPQf25+70x2lGW3fdH7KDeYge7OHp3Niv5bZkHGzb1XZOya2
	Ret71UryNqDB6VIoqlg3VClPW/cmfJpMGhG3F9VNokAeZFf/suAvZk/uWUmUITzTikI5k57Knax
	yeHyenuihZr2gEucn3o7bSXeQYL83MOIHWRJdZrqlbEpXdjjKdglQdL0lq8R0LgXn8lAV3+Ex/x
	JP5uTqVzzA+uk9C7xJXiRaQy9OItpL/zZ2zFfYA==
X-Received: by 2002:a05:6214:6206:b0:91c:52f2:b469 with SMTP id
 6a1803df08f44-92134aae832mr480613676d6.15.1796083919589; Mon, 30 Nov 2026
 16:11:59 -0800 (PST)
X-Mailing-List: linux-input@vger.kernel.org
List-Id: <linux-input.vger.kernel.org>
List-Post: <mailto:linux-input@vger.kernel.org>
List-Help: <mailto:linux-input+help@vger.kernel.org>
List-Subscribe: <mailto:linux-input+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-input+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-input+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261130-playstation-battery-uevent-v1-1-717657f5ea2b@seanjseymour.com>
In-Reply-To: <20261130-playstation-battery-uevent-v1-1-717657f5ea2b@seanjseymour.com>
From: Roderick Colenbrander <thunderbird2k@gmail.com>
Date: Mon, 30 Nov 2026 16:11:47 -0800
X-Gm-Features: Aa3M54rPJ-5SHOtzLzo4P3Lamk9P0Q4ECGkLSyM2k7hCrkWhbbZyXRzZyOeANlI
Message-ID: <CAEc3jaDm8_VOwRNVxXqT8roU+Qd=_KTUiYttdQoBvTjq50fMgw@mail.gmail.com>
Subject: Re: [PATCH] HID: playstation: notify power supply core of battery changes
To: sean@seanjseymour.com
Cc: Roderick Colenbrander <roderick.colenbrander@sony.com>, Jiri Kosina <jikos@kernel.org>, 
	Benjamin Tissoires <bentiss@kernel.org>, linux-input@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Sean,

Thanks for sharing your patch, I think it looks good and approved from my s=
ide.

Thanks,
Roderick Colenbrander
Sony Interactive Entertainment

On Mon, Nov 30, 2026 at 4:07=E2=80=AFPM Sean Seymour via B4 Relay
<devnull+sean.seanjseymour.com@kernel.org> wrote:
>
> From: Sean Seymour <sean@seanjseymour.com>
>
> The driver updates battery_status and battery_capacity from the input
> report handler but never calls power_supply_changed(), so no uevent is
> emitted when they change. Userspace such as UPower only notices on its
> next poll, so plugging in or unplugging the charging cable of a
> DualSense or DualShock 4 shows up in desktop environments late; up to
> 30 seconds in my testing with UPower's defaults.
>
> Compare the new values with the cached ones under the lock and call
> power_supply_changed() after dropping it when they differ.
> power_supply_changed() does not sleep, so it can be called from the
> raw_event path, as hid-logitech-hidpp already does. The capacity is
> reported in 10% steps, so this does not generate frequent events.
>
> The battery is always registered by the time reports are parsed: the
> HID core does not deliver input reports to the driver until probe has
> returned, and probe fails if the battery cannot be registered.
>
> Tested with two DualSense controllers over Bluetooth, swapping a USB
> charging cable between them: the uevent now arrives within a few
> milliseconds of the status change. The DualShock 4 path is
> compile-tested only.
>
> The patch and this message were drafted with an AI coding assistant
> (Claude) and reviewed, built and tested by me.
>
> Signed-off-by: Sean Seymour <sean@seanjseymour.com>
> ---
>  drivers/hid/hid-playstation.c | 28 ++++++++++++++++++++--------
>  1 file changed, 20 insertions(+), 8 deletions(-)
>
> diff --git a/drivers/hid/hid-playstation.c b/drivers/hid/hid-playstation.=
c
> index 24e448076..09c9728ce 100644
> --- a/drivers/hid/hid-playstation.c
> +++ b/drivers/hid/hid-playstation.c
> @@ -707,6 +707,24 @@ static int ps_battery_get_property(struct power_supp=
ly *psy,
>         return ret;
>  }
>
> +/* Cache the new battery state and notify the power supply core on chang=
e. */
> +static void ps_device_set_battery(struct ps_device *dev, u8 capacity, in=
t status)
> +{
> +       bool changed =3D false;
> +
> +       scoped_guard(spinlock_irqsave, &dev->lock) {
> +               if (dev->battery_capacity !=3D capacity ||
> +                   dev->battery_status !=3D status) {
> +                       dev->battery_capacity =3D capacity;
> +                       dev->battery_status =3D status;
> +                       changed =3D true;
> +               }
> +       }
> +
> +       if (changed)
> +               power_supply_changed(dev->battery);
> +}
> +
>  static int ps_device_register_battery(struct ps_device *dev)
>  {
>         struct power_supply *battery;
> @@ -1639,10 +1657,7 @@ static int dualsense_parse_report(struct ps_device=
 *ps_dev, struct hid_report *r
>                 battery_status =3D POWER_SUPPLY_STATUS_UNKNOWN;
>         }
>
> -       scoped_guard(spinlock_irqsave, &ps_dev->lock) {
> -               ps_dev->battery_capacity =3D battery_capacity;
> -               ps_dev->battery_status =3D battery_status;
> -       }
> +       ps_device_set_battery(ps_dev, battery_capacity, battery_status);
>
>         return 0;
>  }
> @@ -2589,10 +2604,7 @@ static int dualshock4_parse_report(struct ps_devic=
e *ps_dev, struct hid_report *
>                 battery_status =3D POWER_SUPPLY_STATUS_DISCHARGING;
>         }
>
> -       scoped_guard(spinlock_irqsave, &ps_dev->lock) {
> -               ps_dev->battery_capacity =3D battery_capacity;
> -               ps_dev->battery_status =3D battery_status;
> -       }
> +       ps_device_set_battery(ps_dev, battery_capacity, battery_status);
>
>         return 0;
>  }
>
> ---
> base-commit: bb9d297a5b045256691b68ddd3aedd25595f527f
> change-id: 20261130-playstation-battery-uevent-2548e911bb36
>
> Best regards,
> --
> Sean Seymour <sean@seanjseymour.com>
>
>
>
