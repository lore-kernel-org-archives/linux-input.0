Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797007548;
	b=lZt23mQYdSFvR/nkANXGYdT7sufpAnK3XNSsePGJbcCy5Wz8BuJb58ecKqsBBVJeejwe
	 XnIcj+Oyk3fGOQ8ZZhHo636mQaKP2WxwrgbuTrwrJAzf0A3SMrNIzjjDHAa7NDl/5Zcga
	 NOErwVlehK+jKi1z5aFh8Q+XV7XN+MnP7Dk/3uwz+3IP5OVYpKI9Zz6dlILIpqXAbUtX0
	 dOr+W0Jd4BF40NcZBrCrPq5nfBEw+HhMBsNZV//b2VCfyXDArbyFfEMUPXR/1vHWiAZLH
	 o4PrNwajYjLL5g9FSOYsidVCXrJ01NWwjvkon4D/5lRidj92Y2FnuAtZqYgjR+DtTGg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797007548;
	h=Received:DKIM-Signature:Date:From:To:cc:Subject:In-Reply-To:
	 Message-ID:References:MIME-Version:Content-Type;
	bh=LIT9dYC5sOGNGYRMv979mAZOV+qr650MxNFVXl4qC0Y=;
	b=OQalfWYIU3bLwrjK0ge3mTVCMZrTcNwQH5jIIaRZARW8VX8jOnKX1VAWKHNXnc57Wpyw
	 GI44pUHywzrjuYfls0mouVsNzFiB77rXW3H6SrWfKmc9DaY8Qe/XJq773X2J8MUVzXEpC
	 HnQpwU6+8g3hF2K0GMOnO8DltkHk9JZRMDDWdwqXoaSwcvpR6BW58OxhxVXtzq+7fGUy9
	 0ALMLlZTr4C5TTVei/fshqrClNVGcrJxzy2qOLwL8k9cugcKRFnE6f/49OYq45GPBKVrR
	 18egOjjIcWbYOAD78Q3e7IGZexjRUXJXh0oEWWZFkOA2OnI00sahOJQOlyKhHs1XXLw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Oe2K6QRr;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C9108606A31A;
	Fri, 11 Dec 2026 16:45:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Oe2K6QRr
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 27BB01F01562;
	Fri, 11 Dec 2026 16:45:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797007548;
	bh=LIT9dYC5sOGNGYRMv979mAZOV+qr650MxNFVXl4qC0Y=;
	h=Date:From:To:cc:Subject:In-Reply-To:References;
	b=Oe2K6QRrcvKoFn+WXrQNykFoYMCDZUOG1FacXWJGjg/QrvP1ENcnRyL4DlSxq34DB
	 saIvZMWPRQduDBmCWpuWxudVM0rnriTLE8W5hGJn0KVnR99RhBMqKwtBDJpDvTPhHz
	 KdXqrYfn0usVPA3g7vZbHArQ59a4Pl3iOoOveMaKIjicMQT+erHHU6xila+0x89fQR
	 RHnzOMQw9yIihbg0Ue5oihZfUppOy1DnmHm0Yk1FVvGcFU3Qsz0wc8JGlq6DUHmijP
	 T197WiA1aJlHPzdWG2qnb/XISrFHkxS/VdOaCTF1UzUIKIRaaOn+U4HQtP6DS69sgp
	 YpRsUKNBdZ2gg==
Date: Fri, 11 Dec 2026 17:45:46 +0100 (CET)
From: Jiri Kosina <jikos@kernel.org>
To: Jason Gerecke <killertofu@gmail.com>
cc: Aamir Ahmed <elb12345@hotmail.co.uk>, Ping Cheng <ping.cheng@wacom.com>, 
    Jason Gerecke <jason.gerecke@wacom.com>, 
    Benjamin Tissoires <bentiss@kernel.org>, linux-input@vger.kernel.org, 
    linux-kernel@vger.kernel.org
Subject: Re: [PATCH] HID: wacom: validate GRAPHIRE_BT report length
In-Reply-To: <CANRwn3Rptpbh_74GaDQ9D54uAFpqUv1VVD17GQBEE+8CAtxQFg@mail.gmail.com>
Message-ID: <q50n7s97-pqo9-25no-599p-rs4n57q556p8@xreary.bet>
References: <AS8P251MB00012F559DCFF177B19F767BC8B42@AS8P251MB0001.EURP251.PROD.OUTLOOK.COM> <7oq0p682-ps92-9986-2rq9-q8n7n7154752@xreary.bet> <CANRwn3Rptpbh_74GaDQ9D54uAFpqUv1VVD17GQBEE+8CAtxQFg@mail.gmail.com>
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

On Wed, 25 Nov 2026, Jason Gerecke wrote:

> > > wacom_graphire_irq() parses GRAPHIRE_BT reports by dereferencing
> > > wacom->data at fixed offsets up to data[7], guarded only by the
> > > data[0] == WACOM_REPORT_PENABLED_BT report-id check. It never consults
> > > the report length, and wacom_wac_irq() does not pass len down for this
> > > device type.
> > >
> > > A malformed, malfunctioning or spoofed Bluetooth Graphire (VID 0x056a,
> > > PID 0x81) can send a report shorter than 8 bytes that still passes the
> > > report-id check. The handler then reads past the received report and
> > > forwards the bytes to userspace as ABS_X/ABS_Y/ABS_PRESSURE/ABS_MISC/
> > > ABS_DISTANCE and battery state.
> > >
> > > On the Bluetooth transports the backing buffer is large and fixed (hidp
> > > copies into input_buf[HID_MAX_BUFFER_SIZE]; uhid uses UHID_DATA_MAX), so
> > > this reads stale in-buffer bytes rather than overrunning the allocation.
> > > It is the same missing-length-check class already fixed in the sibling
> > > handlers wacom_intuos_bt_irq() (commit 2f1763f62909 ("HID: wacom: fix
> > > out-of-bounds read in wacom_intuos_bt_irq")) and
> > > wacom_intuos_pro2_bt_irq() (commit a8e04f3f894c ("HID: wacom: validate
> > > report length in wacom_intuos_pro2_bt_irq")); the GRAPHIRE_BT handler was
> > > not covered by those changes. The issue was found by LLM-assisted variant
> > > analysis of those two fixes.
> > >
> > > Pass the wire length to wacom_graphire_irq() and reject GRAPHIRE_BT
> > > reports shorter than the furthest offset the parser dereferences.
> > >
> > > Fixes: 387142bb8fcb ("Input: wacom - handle Graphire BT tablets in wacom.ko")
> > > Assisted-by: LLM:opus-4.8
> > > Signed-off-by: Aamir Ahmed <elb12345@hotmail.co.uk>
> >
> > Ping, Jason, could you please Ack this one? Thanks.
> >
> 
> Thanks for catching this, Jiri. I'll ack this to get it out of your
> hair since it seems to do the job :)
> 
> Aamir -- I would really appreciate a second patch that addresses the
> *other* cases handled by this function. It looks like everything but
> WACOM_MO should have len == WACOM_PKGLEN_PENABLED, while WACOM_MO
> itself is supposed to have len == WACOM_PKGLEN_BBFUN.
> 
> Acked-by: Jason Gerecke <jason.gerecke@wacom.com>

Appplied this one, thanks.

-- 
Jiri Kosina
SUSE Labs

