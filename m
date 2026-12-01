Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796126067;
	b=YxEklYwtjijShGIwws4nikOYIOSAY5pz7I4GZF8xF7hra6fXOFK8xDL08jqBF/QKGocG
	 0XmoHqvt/CnYIKTMx9FH22fkFBgt1LOqd4s5BEXB7ioEnTMqWSrPe+A/u0VhyMadGvSK0
	 Cu8MU+85EQnZsB+x3tLuGoxmrp/O4EDOsKRCK2XJV3bxH/Trl8z4Vqnzk4LGydJI+lMya
	 RjRpfwIIjNl6RGXaSA/fQb9RHFKshNjFi0lUlSIiJVsUaxnS5kAXC/wofHrbYVZo57XGT
	 x+V/oi+0+Bm9vcX7heWW+g4VmY8HeCi/sgUdNlTmiDdZPXSZnYV1DLwTAPzgM4ICITg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796126067;
	h=Received:DKIM-Signature:Date:From:To:cc:Subject:In-Reply-To:
	 Message-ID:References:MIME-Version:Content-Type;
	bh=Xl0qok6XvXQqvSjDtrN1OnV46221kLcoLYXFaoJmyrg=;
	b=hqpQWi+FNanSq0ZLpEDJMAKRbbo4wVxAuiM0XwWWanCyOCVXl7sdKJPbCEkyfSvD4hoA
	 JsTaZpYEHUKe2Wy+LRtsJf/H+bz7FsFfppF+zcyHgIciobDWoh9OjbxSpW/WCqG83Ikdv
	 V+2dptfJN97ir11GRQpxPHjoep1QojNSKAtSBP8zKJf5m2+sM1oCu5Lfc49kE9mtpc6lW
	 IAgbeAUAxH+wtI2ZLy9I1ouZ/q5hny8XTjnvzfRPAVm37pdKAHescm0zpfIgCXQo/wXHg
	 XpmTeIy+Aeu+8xqTI3t1WKkHfDDcH1aG/BsN11KG4Dz/TpWhT2lokkIDHKPqwHMhdtQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=i5wdZ8ym;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7F2B9606A31A;
	Tue,  1 Dec 2026 11:54:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=i5wdZ8ym
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DE03A1F000C1;
	Tue,  1 Dec 2026 11:54:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796126066;
	bh=Xl0qok6XvXQqvSjDtrN1OnV46221kLcoLYXFaoJmyrg=;
	h=Date:From:To:cc:Subject:In-Reply-To:References;
	b=i5wdZ8ymyU6qJ1xcs8l8WxMBtIx233ZAxHDsuS8ALsV/bgxNWyqxgYs0PrLwv+C2x
	 ZVWbgFuUQ2wRhwCMzYU9RW/7DKlA0L3agUQsWLr+bmgoBJk5Tcx6utNR6wDQCc0z9e
	 gR3g5A6fiy1fiLgIVQSaqgXDsacekiun+MK9HiSJYU6iHCXUSr4+gZzr1rm0oP+26W
	 zw/wxqAX8iqtlWbJXHK714tmgAhIBe6Xp3i0XdWwxn+TtXW+gWmTcOIXha+/HnemTt
	 Se4T5TTFiV9WSvcHZji8BipYjpVZTZBnD9/2TtVL/VIkqWBJpYpxq9A3wtl83SnOEL
	 ZxD834i22xf0Q==
Date: Tue, 1 Dec 2026 12:54:23 +0100 (CET)
From: Jiri Kosina <jikos@kernel.org>
To: "Derek J. Clark" <derekjohn.clark@gmail.com>
cc: Benjamin Tissoires <bentiss@kernel.org>, 
    "Pierre-Loup A . Griffais" <pgriffais@valvesoftware.com>, 
    linux-input@vger.kernel.org, linux-kernel@vger.kernel.org, 
    kernel@lists.opengamingcollective.org
Subject: Re: [PATCH v2 00/11] HID: hid-lenovo-go-s: Fix various bugs
In-Reply-To: <20261017013956.2440130-1-derekjohn.clark@gmail.com>
Message-ID: <q0185s0r-7nnn-88s1-3362-850r670n8n7s@xreary.bet>
References: <20261017013956.2440130-1-derekjohn.clark@gmail.com>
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

On Fri, 16 Oct 2026, Derek J. Clark wrote:

> This series fixes various bugs in the hid-lenovo-go-s driver
> 
> Patch 1 fixes a dropped error on return from mcu_property_out().
> 
> Patch 2 creates a mechanism to ignore stale responses if they timed out
> in the previous command.
> 
> Patch 3 fixes a deadlock if the device is removed while cfg_setup() is
> running.
> 
> Patch 4 adds missing pm_ptr to the reset_resume function pointer.
> 
> Patch 5 adds a kobject_uevent notify during reset-resume to ensure the
> os_mode return is caught by udev.
> 
> Patch 6 adds a suspend callback to cancel delayed work and re-queue the
> cfg_setup if the device was suspended prior to or during the work.
> 
> Patch 7 moves attribute init to the end of cfg_setup, ensuring the
> attributes can only be used once the MCU is ready.
> 
> Patch 8 reorganizes hid_gos_cfg and renames it to gos_cfg_drvdata in
> preparation for later fixes.
> 
> Patch 9 moves the static led_classdev to become a member of the drvdata
> struct.
> 
> Patch 10 moves drvdata from a static global to a device allocated
> struct.
> 
> Patch 11 stops and closes the HID device when probe fails.

Some of the patches don't apply cleanly any more (sorry for the delay), 
could you please base it on for-7.5/lenovo branch and resubmit?

Also, it seems like some of the patches we'd like to have still in 7.4, 
but not all of them.
If you could separate this into two sets, one for 7.4 and one that could 
wait go in 7.5, that'd be appreciated.

Thanks, and apologies again for the delay,

-- 
Jiri Kosina
SUSE Labs

