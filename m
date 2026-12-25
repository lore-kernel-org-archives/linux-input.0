Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798227897;
	b=UXHd9r1nAYt8Q+D1T65uIs0UShc4uRUExmveYc9lKpMfyjO2sd3nMhi5uhdKICE2j6r/
	 L3/mlUK4gNUL6NaEjrTQMVQs0B3jyvz743T/Hfhrv1CMpLwQ3SSNHtLhOmJbch7ooSet0
	 KXHYm1h54slc4zMiTtG4ucNKsDmX07/26WC/ailYLQH2hOfkNnoRtBHT1vCT3m0rX3nEl
	 QZMaX9qEFJn6U6JlzA61fcweK+nd52fxdb3yt895ixEbWAmiVgXkjeQyRLeV3lby9/WdE
	 EEjoh7emDImeH5BTnF/ihyCZME9Pnrje1WhGDyHbI0h34ACqiMpLvrTbfKRhM5SZ8QA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798227897;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=EP2/osaOWSd000lRFwRF+rbOhFSiONfH55wZYSO4Q9s=;
	b=qenZb7TXy/0ZTBp2T/8iqRdHX/mH2VBQBbik5pkXL/jBEKpzHkmv2kSs2AMWOjs89tIl
	 dQVSiDbvwXHbDXa298CbLEmYo72EQ+mbDwhd0nq50LtA9b4KLuV+UBVF6fet3YpdCRs78
	 pq+u8hLo0T+dKJsG3VLhe/32xqNLi0ZqBrJvDm9dGUZi0CFyU72fGzJLWP4B7GjZczftX
	 JmLPRFRbDzbCYuA2bHlpWmXfIJPAc3S7FqBR1MuAKgSCti/Qu6LY9J6iZ9S9nZc4rrJN8
	 sBA6hqxhunyZjRfkolZePtsdVlieWm9p/a1cAL6Flfpz4R31guXDxs3sq3PjLdC88fQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=C8hm0eV9;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9F4AA606A31F
	for <linux-input@vger.kernel.org>; Fri, 25 Dec 2026 19:44:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=C8hm0eV9
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1F39B1F000D9;
	Fri, 25 Dec 2026 19:44:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798227897;
	bh=EP2/osaOWSd000lRFwRF+rbOhFSiONfH55wZYSO4Q9s=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=C8hm0eV9YcE1pr6YQPBbr09m8qKvSdJPl4n6jw1F3oKJaNIfdU9ouh9/9Hiktb2+t
	 E7mApvtsPidVjYoO8waF7p23UWHQ3qE0TaYEKw3dLaykCgBXSmz8yCFplwSUswXio2
	 9KyqDsLSe/IHpkhPznQEPkkgWc+w2zV9+ajyt4GobjtZwKQytah9clhr5L16T3981A
	 GaWMTZYIuINMoqIpUu/9n/UoNx9XGXYfEYmBd10ENE3kMTAvdBzqpHk/44xYAiQ6js
	 9N3AqyLtFA4flmxHyrm0YSqwQxG7GZsQsRO8V+Z7vAvtHPePZ8AWMXvx2ZBSpAk1u9
	 7DRtSf50Ttztw==
Message-ID: <sashiko-outbox-288404@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] HID: roccat: add timeout budgets to busy-status polling
 loops
Reply-To: sashiko-reviews@lists.linux.dev
To: "Daniel Owens" <dowens@arescorporation.com>
Cc: =?utf-8?b?bGludXgtaW5wdXRAdmdlci5rZXJuZWwub3Jn?= <linux-input@vger.kernel.org>, dmitry.torokhov@gmail.com
In-Reply-To: <PH1P110MB1363D2EFBE2B880223CED285DA25A@PH1P110MB1363.NAMP110.PROD.OUTLOOK.COM>
References: <PH1P110MB1363D2EFBE2B880223CED285DA25A@PH1P110MB1363.NAMP110.PROD.OUTLOOK.COM>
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
Date: Fri, 25 Dec 2026 19:44:56 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Low] HID: roccat: missing Fixes trailers for unbounded polling loop
  fixes
- [Low] HID: roccat: sleep before deadline check in roccat_common2
  status poll
--

commit 8ae43c0e74d74fe7616b3ce283bacf01f3d0e3a5
Author: Daniel Owens <dowens@arescorporation.com>

> HID: roccat: add timeout budgets to busy-status polling loops
>
> roccat_common2_receive_control_status() in drivers/hid/hid-roccat-common.c
> and kone_check_write() in drivers/hid/hid-roccat-kone.c poll a
> device-reported status field in a loop using msleep() with no retry limit
> or wall-clock timeout.
>
> A malicious or malfunctioning USB device that keeps reporting BUSY holds
> the calling task in TASK_UNINTERRUPTIBLE (D) state indefinitely while
> holding the per-device mutex, leaving user-space sysfs/ioctl callers
> unkillable and triggering hung-task warnings or panics.
>
> Add jiffies-based deadline bounds to both polling loops and return
> -ETIMEDOUT when the budget expires.
>
> Reported by Daniel Owens of ARES, Ron Edgerson of Amtrust, Cory Dunn
> of Citizens Bank, Logan Coulson of RSM
>
> Cc: stable@vger.kernel.org
> Reported-by: Daniel Owens <dowens@arescorporation.com>
> Signed-off-by: Daniel Owens <dowens@arescorporation.com>

[Severity: Low]
This fixes unbounded busy-status polling loops in both drivers and is
marked for stable.  Should it include:

  Fixes: 14bf62cde794 ("HID: add driver for Roccat Kone gaming mouse")
  Fixes: 4728f2dc9f8e ("HID: roccat: move functionality to roccat-common")

> diff --git a/drivers/hid/hid-roccat-common.c b/drivers/hid/hid-roccat-com=
mon.c
> index 4465ef95d32ad..b833711cc5e43 100644
> --- a/drivers/hid/hid-roccat-common.c
> +++ b/drivers/hid/hid-roccat-common.c

[ ... ]

> @@ -101,7 +111,10 @@ static int roccat_common2_receive_control_status(str=
uct usb_device *usb_dev)
>  			return -EINVAL;
>  		}
>
> -	} while (1);
> +	} while (!time_after(jiffies, deadline));
> +
> +	dev_err(&usb_dev->dev, "device is still busy, giving up\n");
> +	return -ETIMEDOUT;
>  }

[Severity: Low]
Should the deadline be checked before the 500 ms sleep in the
ROCCAT_COMMON_CONTROL_STATUS_BUSY case?

Right now that branch runs msleep(500) and continue before reaching the
while condition.  When the deadline expires during the USB transfer or
during that sleep, the task sleeps an extra 500 ms in uninterruptible
state while holding the per-device mutex and then returns -ETIMEDOUT
without polling the device once more.

Checking time_after(jiffies, deadline) before calling msleep(500) avoids
the trailing sleep, matching kone_check_write().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/PH1P110MB1363D2EFBE=
2B880223CED285DA25A@PH1P110MB1363.NAMP110.PROD.OUTLOOK.COM?part=3D1
