Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797007361;
	b=3NDppUMtkXEzvRFnYnkVDdylkITFRAZ7X7Oy5d8nokTFJJGghIsWLQW8LmeGgM36FucZ
	 mYnuhi3wovNsz8EIh40x773mGcUyG2NCSXKq9aFXITPC8ui9HxO7LPS0BmkeUUux6uL8M
	 Xp3hadDYBJxoMpm4ivefRxgaTwBY3ZRcneNMyo+mPanU832MCFVktI/XacG0ch4+Ahsrs
	 YVi54QNnFY4pcxzRcihf41WqBkVLMKMxSYeBodYnvxNTiSTbY/Ha2H+PFmtyQsjR+YIpa
	 tMYEpBPCa+l4U/2omvyB/7mViCCM4CwU2cnDHNL6LuB98Xsf3t/ETc8c711w5T9i4jg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797007361;
	h=Received:DKIM-Signature:Date:From:To:cc:Subject:In-Reply-To:
	 Message-ID:References:MIME-Version:Content-Type;
	bh=bBzmWktq+NNYf69ypFdN5nGBYnWt7idkD6gGiH9khCQ=;
	b=aOCqCRQdymCOQgjCuGZfXOFhYqdUVHBKke9dMlSYrLNGj68B04H7khKKKl4SJ4Vg3Seh
	 Ch0D7rUTbNLeKPqQ23wq10YZbLnJ7pfgl38btqPxDQhaqSLJGqpRJx1pRuQG5SFa8dI9H
	 1cSN09NIJBz92nPF1xnrn0KhrVVdWvp1gn/5TUN0SVhcY3K76fkooDIhdzCrnVvb2fCV4
	 nmAl2XLpLsvg0C3na5qlkqUddOJXmVYsf3jid/rKLfGkuhMn/xdmZlh3e0EVjScWMEVJH
	 mV2o4LrXXK+nB2eb5ccQAlq2MK4D769UkltmxqPFGWM3Sw76Nuv4lBPM6XmxtRPghqw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MGp4utCf;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D0E1B606A31A;
	Fri, 11 Dec 2026 16:42:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MGp4utCf
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E16E11F01562;
	Fri, 11 Dec 2026 16:42:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797007361;
	bh=bBzmWktq+NNYf69ypFdN5nGBYnWt7idkD6gGiH9khCQ=;
	h=Date:From:To:cc:Subject:In-Reply-To:References;
	b=MGp4utCf18cyoqeKlkssbOEIH13t/Nf+TePGcU7d1SzWsD2Vozlx6sOsamyHDFpod
	 a9QaJCL3cr6+TxvFatv5a4jCB52KUNCQXwFGATC/jFwX8Yu6s45Y1pWW3xNII3S986
	 u+NZgC6mxz80UsxVcf0TW/qJNJumIfBCQKCbvLbtwF7b7BnDNZOrJ5RwEptyqZcBk6
	 KjM+19FB/reE7e5r4wVClWTY+dg1Aqwd9Vp88wzTheVJIjcutEwk2puRAiGatcvy9s
	 gcnRhcwlJLEUEn/mPcSJee3DOR/9BgTgC/ljolvITYxg0HP7CsoqSLTCva5lOCZl+I
	 Kss+Z4Zhzu+Yw==
Date: Fri, 11 Dec 2026 17:42:38 +0100 (CET)
From: Jiri Kosina <jikos@kernel.org>
To: Ziheng Wei <zihengw03@163.com>
cc: Benjamin Tissoires <bentiss@kernel.org>, linux-input@vger.kernel.org, 
    linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH] HID: cougar: do not resurrect a zeroed shared object
In-Reply-To: <20261115080219.910186-1-zihengw03@163.com>
Message-ID: <018n8s7n-3q27-r550-srro-7598p8r7q82q@xreary.bet>
References: <20261115080219.910186-1-zihengw03@163.com>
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

On Sun, 15 Nov 2026, Ziheng Wei wrote:

> cougar_get_shared_data() calls kref_get() on any entry it finds on
> cougar_udev_list.  The entry itself is removed only from the kref
> release callback, which runs after the refcount has already reached
> zero:
> 
> 	cougar_remove_shared_data()
> 	    kref_put(&shared->kref, cougar_release_shared_data)
> 	        /* refcount is now 0, entry still linked */
> 	        cougar_release_shared_data()
> 	            mutex_lock(&cougar_udev_list_lock)
> 	            list_del(&shared->list)
> 	            kfree(shared)
> 
> A concurrent cougar_get_shared_data() that already holds
> cougar_udev_list_lock still finds the entry and increments a zero
> refcount.  refcount_t reports "addition on 0; use-after-free", the
> release callback then frees the object, and the reviving probe's devres
> action writes into freed memory.
> 
> This was triggered by binding and unbinding two interfaces of the same
> emulated (uhid) device concurrently through
> /sys/bus/hid/drivers/cougar/{bind,unbind}.  hid_bus_type does not set
> bus_type.need_parent_lock, so the two sysfs writes run in parallel on
> separate CPUs.  KASAN on v7.3.1:
> 
> 	refcount_t: addition on 0; use-after-free.
> 	 cougar_bind_shared_data+0x53b <- cougar_probe <- __hid_device_probe
> 
> 	BUG: KASAN: slab-use-after-free in cougar_remove_shared_data+0x5e
> 	Write of size 4 at addr ffff888013723550
> 	Allocated by task 534: cougar_bind_shared_data+0x2fb
> 	Freed by task 176: kfree <- cougar_remove_shared_data+0xba
> 
> Use kref_get_unless_zero() and skip an entry that is already being
> released, as Documentation/core-api/kref.rst describes for lookups,
> so the probing interface allocates a fresh shared object instead of
> resurrecting the dying one.
> 
> Found by LLM-assisted static analysis, then reproduced with uhid as
> described above. Not tested with a real Cougar device.
> 
> Fixes: b8e759b8f6da ("HID: cougar: Add support for the Cougar 500k Gaming Keyboard")
> Cc: stable@vger.kernel.org
> Signed-off-by: Ziheng Wei <zihengw03@163.com>

Applied, thanks.

-- 
Jiri Kosina
SUSE Labs

