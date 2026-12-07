Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796654005;
	b=Dpp2SNenuAdtOuO09dfZYk7CfDTLEuzl6eWAlDHmOQIIcAqqMxtJ8GQb468rNhvXh5VC
	 k4jZbrK+Q9XiBeTYzqWvSVeMnsTHmAKCkL3d7eCO10Ji4pvjN42L2vbBTzLC70SZ/TuZ/
	 WTCmcNxIGYfKMwohUV2KuKhHXkvsbblNM1ZX43xHDUT8nA30mw4auZA3eJ1SP+MNRva3w
	 o+9f7SFGsCh/7KBKDIm4ludvixBeN2C9223V8uWa16q7RmBHnGijrKzOA5c8hx74e+N0O
	 T+YijjkL5wh8kT/Z5S9qfx9Git//qhivDUyPETW6xbclWaCJq/QJg7FhcSJTEyL9efQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796654005;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=3nYi8YaUhq/YjuBpkS6wXjRRvaP3v/dQThtzOUmBupk=;
	b=BvMIAiEm7LSqTlQ3o8tivAuEGxkOqU+NZoojRCn1Hw5b0TB/RG7yPc0IVazomHHqC2Dw
	 sxevyVDBfvknv0AcEISdbJkAvS5tMozOOQsGvYbHCa3OfrvRr2RS5WNRwnGT+sa2MJ6Ri
	 5x1Dk9Z9BO03eWjbQJDODFkxff/ZVbsUFr+FGrYFw4/W2DmAGxSQcMugp2qD/do4tczNL
	 qNEuBB+SquRx0H8P9wxopa2H/o3kzFhUgj3MrOpHyTC/10unqRKg99b703nUb0oi98Uxx
	 Kej/8+rI9u52nQzhGbzHHuSBsK3gVY5wXbb+4bGPPDvwtwFNu1u3FACRu/dIM1GyOew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jTUSHf2k;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C5C91606A337;
	Mon,  7 Dec 2026 14:33:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jTUSHf2k
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 747A61F00A13;
	Mon,  7 Dec 2026 14:33:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796654005;
	bh=3nYi8YaUhq/YjuBpkS6wXjRRvaP3v/dQThtzOUmBupk=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=jTUSHf2k21JzV6sgA4WwFpr5pubufI1JCzDDJSlCSA5ewNNp3mB0UP72y0cKI/wRh
	 SmAO5l/CQ+ofLPpZwVYK6AQztHuBdFn1bCO6RYI8QxX4gsqw5jzPDjVurlSX4Uni0E
	 FA3OxXqg17hzkq5FNYcBK7AcnwPLAFfM99POKw5RmLQjxpI+9vpsO4ta90xpF+ebd3
	 A9TpeH1bXrHR4NhCb5KU+VOQvcwqk8i9va2RSCWDmxQNoJd86PD/0feBLVMKuKNiE4
	 JwMzO9TnC0nQYlsBgDh5/s2/TM6jqzoj7arCIYBg9r2DpBaD3irM0rtK1Q/zbzW1x4
	 a5djYQ7jHrlgw==
Message-ID: <sashiko-outbox-254248@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 1/3] leds: class: Refuse sysfs writes once
 unregistration has started
Reply-To: sashiko-reviews@lists.linux.dev
To: "Adrian Ambrozewicz" <aambrozewicz@nvidia.com>
Cc: linux-input@vger.kernel.org, linux-leds@vger.kernel.org, dmitry.torokhov@gmail.com, lee@kernel.org
In-Reply-To: <20261207-leds-unregister-v1-1-aambrozewicz@nvidia.com>
References: <20260709101210.104975-1-david.lee@trailofbits.com>
 <20260709103011.60FE51F000E9@smtp.kernel.org>
 <20260723112813.GA3363113@google.com>
 <20261207-leds-unregister-v1-0-aambrozewicz@nvidia.com>
 <20261207-leds-unregister-v1-1-aambrozewicz@nvidia.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 14:33:25 +0000
X-Mailing-List: linux-input@vger.kernel.org
List-Id: <linux-input.vger.kernel.org>
List-Post: <mailto:linux-input@vger.kernel.org>
List-Help: <mailto:linux-input+help@vger.kernel.org>
List-Subscribe: <mailto:linux-input+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-input+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-input+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] leds: class: Fixes tag cites c3bc9956ec52 instead of
  14b5d6dd40b3
--

commit 7a5215a0326bec0c8d0f4bc0321f5d8b3fc690a1
Author: Adrian Ambrozewicz <aambrozewicz@nvidia.com>

> leds: class: Refuse sysfs writes once unregistration has started
>
> led_classdev_unregister() removes the trigger and flushes
> set_brightness_work, but sysfs attributes stay writable until
> device_unregister(). Since commit 32360bf6a5d4 ("leds: Introduce ordered
> workqueue for LEDs events instead of system_wq"), brightness_store() does
> not flush the queued work, so a write in that window leaves work running
> after the driver frees the LED:
>
>   BUG: KASAN: slab-use-after-free in set_brightness_delayed+0x2e9/0x320
>   Workqueue: leds set_brightness_delayed
>   Freed by task 1:
>    devres_release_all
>    unbind_store
>   Last potentially related work creation:
>    brightness_store
>
> A trigger write then attaches a trigger nothing detaches from the freed
> LED. That part dates from commit c3bc9956ec52 ("[PATCH] LED: add LED
> trigger tupport"). David Lee posted an earlier fix [1].
>
> Make led_sysfs_is_disabled() report LED_UNREGISTERING too, and set the
> flag under led_access before removing the trigger: a write to a class
> store checking it either completed before, with its pending work drained
> during teardown, or fails with -EBUSY. The trigger core changes
> led_cdev->flags under trigger_lock alone, so take it too. Clear the flag
> on registration so re-registered LEDs accept writes.
>
> In QEMU on a v7.4-rc1 based tree, unbinding a test driver gave 646 KASAN
> reports in 300 cycles under brightness writers and at least 1902 under
> trigger writers before the log was cut; none in 300 cycles with this
> series.
>
> Fixes: 32360bf6a5d4 ("leds: Introduce ordered workqueue for LEDs events i=
nstead of system_wq")
> Fixes: c3bc9956ec52 ("[PATCH] LED: add LED trigger tupport")
> Cc: stable@vger.kernel.org # needs adjustments for <=3D 7.3
> Link: https://lore.kernel.org/linux-leds/20260709101210.104975-1-david.le=
e@trailofbits.com/ [1]
> Signed-off-by: Adrian Ambrozewicz <aambrozewicz@nvidia.com>

[Severity: Low]
Should the commit message and Fixes: tag cite 14b5d6dd40b3 ("leds: Fix race
between LED device uevent and actual attributes creation") instead of
c3bc9956ec52 ("[PATCH] LED: add LED trigger tupport")?

In the earlier commit, led_classdev_unregister() removed the trigger
attribute via class_device_remove_file() before detaching the trigger.  The
post-detach write window was introduced when the later commit moved those
attributes to class dev_attrs and dropped device_remove_file().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207-leds-unreg=
ister-v1-0-aambrozewicz@nvidia.com?part=3D1
