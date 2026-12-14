Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797284449;
	b=I0FiGlReOB6m7CQ0zoJ7xB+B5mIoxS+n6ipGMDEIQc02ttpkcYpeidgzO6jRL13Bvhhf
	 oxxwX09ycqbAzSfvca6sZ6ize05GPkQWdOYx6ONUgDsRadBC9zQfxMeH2qB3igpRCd2Ti
	 M6ZmkBDKKJ6qjZB6VybWsrDSbtgFMUnPH9uGo2BWNW9SA8Gv3iE6l3wb1AeSqAzVNAoYL
	 LugmpSVGgZv1NXzDxtEbnEeY/8bfpoFH7KwhFiKPQc82XV6r4RoaTKaO5glV7j5DPuLD6
	 MQZ9VAuGcia/dTDTJiC/4WOcfVlufdCzCYy3l6824Mp2YSoE+466G5X+BoK9eD1/V+g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797284449;
	h=Received:DKIM-Signature:Date:From:To:cc:Subject:In-Reply-To:
	 Message-ID:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=uLvz3GKJT2i5fd82txajQteNfTmDLFTPjKyWHkxt41Q=;
	b=lRLd0dwgUPZS0fT+L/+3UdRKCYaWfaVIPVoDMkSDIaLmgYkVkUJK7hzn/42RYMF2lxWD
	 0f5zRZegfUh+YUEjn04GYj6S+w67g1BLZvutJcMRCsoHtOGYcwnS+X788t7djvYGUev05
	 u7K5vkVPLi6svoiKGOad+4yOWPQ2cFcad3cfwv3AsQIWv3SO5ZViy+7RdjvewlioR7faT
	 njKlNRAMc2D6WBoK+RM7tGpxFzszTB/yFwfVaMFquwY/Z8Ihb482A9XzYU6anCwFNEnnt
	 VI+JVTgdWkhmAX7vA8OU1ZzvLpNRL0dZR8MIijpR6w2P09dNh7lyCD4IJJ/PLioCVnw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NjxMAl25;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 03233606A68C;
	Mon, 14 Dec 2026 21:40:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NjxMAl25
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 25EE81F01566;
	Mon, 14 Dec 2026 21:40:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797284448;
	bh=uLvz3GKJT2i5fd82txajQteNfTmDLFTPjKyWHkxt41Q=;
	h=Date:From:To:cc:Subject:In-Reply-To:References;
	b=NjxMAl252D3ymFafOpU8ptf0FdNsHdkBQvsVjqv+oj4D2y52EH/hSl6wjRH7kyulr
	 Q1EKuTZbQv1EAStxMUpZLWuKWKqOt8ERj0F7fly172VnI2HqQyQeDHDVpVAaTpeeNv
	 yjABW0dRkCHrB8c8G3cijxLBG8U98EAMxs9QrvxPYEoTmqNEKZ31mF71KvbEJE4pxF
	 Oa1detSG21TGbCf2TbnLSrfwiPaiR1l2l1aGpjmlfYb2by5NhNp63ylyNBhfxAlF3x
	 HIxIvlxeDcUvUrdNOZjz64SU463jg67DndTKa3zOBxKDiExT94Dbe2JiCFtsqBTe/u
	 OdZxRqUBvZW0w==
Date: Mon, 14 Dec 2026 22:40:46 +0100 (CET)
From: Jiri Kosina <jikos@kernel.org>
To: =?ISO-8859-15?Q?Yannick_M=FCller?= <mail@ynnk.dev>
cc: Benjamin Tissoires <bentiss@kernel.org>, linux-input@vger.kernel.org, 
    linux-usb@vger.kernel.org
Subject: Re: [PATCH] HID: usbhid: drop pending output reports in
 usbhid_stop()
In-Reply-To: <20261127084612.222563-1-mail@ynnk.dev>
Message-ID: <5q39o7s1-r621-or89-6r14-n98r0n8s71q1@xreary.bet>
References: <20261127084612.222563-1-mail@ynnk.dev>
X-Mailing-List: linux-input@vger.kernel.org
List-Id: <linux-input.vger.kernel.org>
List-Post: <mailto:linux-input@vger.kernel.org>
List-Help: <mailto:linux-input+help@vger.kernel.org>
List-Subscribe: <mailto:linux-input+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-input+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-input+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=ISO-8859-15
Content-Transfer-Encoding: QUOTED-PRINTABLE

On Fri, 27 Nov 2026, Yannick M=FCller wrote:

> Each entry of the queue (usbhid->out[]) points to the
> struct hid_report it was built from. The queue lives in struct
> usbhid_device, which exists as long as usbhid is bound to the USB
> interface. The reports only live as long as one HID driver binding:
> hid_device_remove() frees them with hid_close_report() right after the
> driver has stopped the device.
>=20
> usbhid_stop() empties the control queue but not the output queue, and
> usbhid_start() does not reset it. Output reports that are still queued
> when the HID driver is unbound, for example because the device has not
> completed its interrupt-OUT transfers, therefore survive a rebind. The
> first output report after the next usbhid_start() restarts the queue at
> the old tail. hid_submit_out() then reads the stale report which
> at this point has already been freed resulting in a use-after-free.
>=20
> Drain the output queue in usbhid_stop() along with the control queue.
> Make hid_irq_out() leave outtail alone when the queue is already empty,
> so that the completion of the URB killed right afterwards cannot move
> outtail past outhead.
>=20
> Fixes: a7197c2e4120 ("HID: Handle driver-specific device descriptor in co=
re")
> Cc: stable@vger.kernel.org
> Signed-off-by: Yannick M=FCller <mail@ynnk.dev>

Applied, thanks.

--=20
Jiri Kosina
SUSE Labs

