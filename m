Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798631511;
	b=Y1wnC0YZ4ZMotSg6M7aB7DBQUt7QsxEkV4lLvnYRV2ZKWRdz9cow3HUygTZ8TqdZTg7H
	 6UC1tUBUUgR1VDoD7bwK+2nhyjjfSYEf3mXyhunQM2eHkmr6OtfrkqQ2UXSLtm4kgMj9b
	 +XMoZ37dvCkRyhymcNM3qqkRXL8IiCsd1/Oms8MPclli1MqSe6/2h8FfhGN7raZiT8OEK
	 wbCp/cvW42Mq21EFU+ZS8jphhQVSivo9BdMdDWRI68WzX22FKxBKtX12h/XpjOyo/4588
	 GpaBmsu7YXiusOh2kN3JBZhe8CkVVnKCDL3ozyJ1QtUrjGbjuWLLZNrIvPirVJl/kNw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798631511;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=YFruGKmZVgj6Y8PjKye2nbFdgFmrNXIhyr2eMY7/LP4=;
	b=TqJglB0W1kdIOZcK3kesS5WYtykoraybjyMQhaiT/fQ/Pt3Q1NHu5ut4L8DHlWmZmnBe
	 WCygqKX+mfJptHckKb20QOBWGTkfOTrleznDE33XTlYqOvhHT5Z/pg3SWx8OgTACaHIPd
	 4OYL4gFWr2vAr72PxRxw/Gk2/OBOQjhorRv9BCSEbS9l0IZaJJrYUYGERddzNgHzwicBp
	 fEeBfAvnrJa8zL3ekqe+m32/nYSHORCoZ7EidZEADqe8rORIglpbHUDTdFy99euXsBFWw
	 4FFbgjosTFOkA0sMAS1C+iJS/r//znsp3kWzDuO3vMOL2yzRclMR7gNNV76vldc4zKQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Jl4RWtlb;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AEC2C606A31F;
	Wed, 30 Dec 2026 11:51:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Jl4RWtlb
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 63CAF1F000D9;
	Wed, 30 Dec 2026 11:51:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798631511;
	bh=YFruGKmZVgj6Y8PjKye2nbFdgFmrNXIhyr2eMY7/LP4=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=Jl4RWtlbCTyUc7a6IVvYzaniN8k1l4ZEu4rdnUq75pRirhn2V0teaYFk8/a9jw4+2
	 teT2xn6MBSCGOowiZ38jb1e6pxR9YkS22nI0SpRSrhktI6jWZTHpcl3YmZkeBBmRUO
	 TO8bK8KUdD8iCM4/yTFUmOtjjznOLKlyNE2eT+s+vKxI4xm6+A7cHfxA6AIFZLCGC8
	 6A4KISPt/z4A8hn0qRpyKEgPFJCblGU0p9JcB93NxyIDnROrFl1BT5YtHlF3ZNmMG8
	 q0vtqR+z1aoWxQBdM+xhJJ/ExHvls0Z03VLd9IOKg56zjXXbbPqkhM8q6geA9WnvNA
	 aBvShvVcuBsBA==
Date: Wed, 30 Dec 2026 11:51:43 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: Adrian Arjoca <ardox@axos-project.com>
Cc: bentiss@kernel.org, jikos@kernel.org, linux-iio@vger.kernel.org,
 linux-input@vger.kernel.org, linux-kernel@vger.kernel.org,
 srinivas.pandruvada@linux.intel.com
Subject: Re: [PATCH v2 4/4] iio: light: hid-sensor-prox: Initialize default
 low presence threshold
Message-ID: <20261230114549.58156c1b@jic23-hlaptop>
In-Reply-To: <20261214123631.49292-1-ardox@axos-project.com>
References: <20261213190001.19e397b4@jic23-hlaptop>
	<20261214123631.49292-1-ardox@axos-project.com>
X-Mailer: Claws Mail 4.4.1 (GTK 3.24.52; x86_64-pc-linux-gnu)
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
Content-Transfer-Encoding: 7bit

On Mon, 14 Dec 2026 13:36:31 +0100
Adrian Arjoca <ardox@axos-project.com> wrote:

> On Sun, 13 Dec 2026 19:00:01 +0000
> Jonathan Cameron <jic23@kernel.org> wrote:
> 
> > > On some HID Human Presence Detection (HPD) sensors (such as the
> > > Shinetech ASUS HPD sensor), the low presence distance threshold
> > > feature defaults to 0 on cold boot and after system resume, preventing
> > > presence state transitions from firing.
> > >
> > > Query HID_USAGE_SENSOR_DATA_MOD_THRESHOLD_LOW during probe and on
> > > resume; if unset or out of range, initialize it to a sensible default
> > > (1200 mm, clamped to the device's reported min/max feature bounds and
> > > converted to the attribute's HID linear unit exponent).  
> >
> > What is the impact of it not being set?  Can userspace turn it on later
> > for example?  I'm not entirely clear why a kernel fix is the right choice.  
> 
> Without this threshold set, the firmware leaves it at 0 on cold boot and
> after s2idle resume, which causes presence detection transitions to never
> fire at all (presence stays stuck at 0 regardless of distance).
> 
> Currently hid-sensor-prox does not expose
> HID_USAGE_SENSOR_DATA_MOD_THRESHOLD_LOW via IIO sysfs/events, so userspace
> (such as iio-sensor-proxy) has no way to configure it. Initializing a
> sensible non-zero default in the driver makes HPD functional out of the
> box, while still preserving any valid non-zero value already configured by
> firmware or userspace. If exposing it as a configurable IIO attribute is
> also desirable, that could be added on top as a follow-up.

Ok, given this is a the only purpose of the sensor I'm not that bothered
if a threshold is set by default.  If it were a device that had DT we
have some precedence for putting that threshold in there (as it is kind
of a device specific thing). Here, if there isn't an 'always good' value to
use then we'd have to expose controls and set it via udev or similar.

If we want to add control it would generally be around the event detection
rather than the proximity channel. I'm not entirely sure how that would work
here.  I vaguely recall some precedence for doing this but can't remember
what driver it was in.

I'd like a bit more on how this device actually presents its data.
1) Fixed frequency output of whether presence detected or not?
2) Event on change of status e.g. 0/1 value (which should really
   be going via the events interface, not the buffer). 
3) Something else? (hysteresis based change detection and range 0-X values
   for example).

Jonathan

> 
> > > +static int __maybe_unused hid_prox_suspend(struct device *dev)
> > > +{
> > > +	if (!hid_sensor_pm_ops.suspend)
> > > +		return 0;
> > > +
> > > +	return hid_sensor_pm_ops.suspend(dev);
> > > +}  
> >
> > Should this be using the pm_runtime_force_suspend() helper to avoid bothering
> > to suspend the already suspended?
> >  
> > > +static int __maybe_unused hid_prox_runtime_resume(struct device *dev)
> > > +{
> > > +	struct iio_dev *indio_dev = dev_get_drvdata(dev);
> > > +	struct prox_state *prox_state = iio_priv(indio_dev);
> > > +	int ret;
> > > +
> > > +	if (!hid_sensor_pm_ops.runtime_resume)
> > > +		return 0;
> > > +
> > > +	ret = hid_sensor_pm_ops.runtime_resume(dev);  
> >
> > Similar to above. There are helpers for this corner.  
> 
> Makes sense, I'll check how hid_sensor_pm_ops in hid-sensor-trigger.c
> interacts with runtime PM and switch to the standard PM helpers
> (pm_runtime_force_suspend()/pm_runtime_force_resume() or equivalent) in v3
> once we also have feedback from the HID sensor maintainers.
> 
> Thanks,
> Adrian
> 

