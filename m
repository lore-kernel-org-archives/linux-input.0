Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798723148;
	b=X+JGhDYbIXZxhI9KdvuJaj5hfW/FLWSy60Ujhzgkm4AojWzvbMGLQx6kGzut/5Nvf/BR
	 y7INDrJPeWNC/ge28CVpSBiwjtHMk/9dUUQ7yQ01GNEAGOhparSOL/zWocvLT2hnazaXK
	 k3Fyah5Bb9Y6UDIaMka4yrCGpbBk3y1Jp+8NtVzIY9H2QfgOcbHvwCN1p+mehAUXxQvo6
	 TrXIbC5nZ+ROChQk+ErlYNwOKgRbJAnwfUYBVfjOzFf9rmdkInB1m2sM65HDYb8+cKemd
	 i060bxCy+grAjhG2XhTaTDVdfCNULd9vFUML02tByLr+1ire3bHDUg1u9jy56EgTZiw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798723148;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=+CjHGAAbBIEDDbUnhIUqf4BPrv8+2iuelPOPNaqxfEA=;
	b=1saId1UJhUpxmQWq1DpykuT3CM8JjSYKzk+ecGzXe47yCptLPei5X+8blAVevzLjcmsZ
	 /dVFaUap3Sk1OBhX5eF9o5ZytSrbQNAvKGiG76ooJimsncUBptHKERNDbGr5yG6v8v6OM
	 y3h5MzXQd0YVwq6PlaQtcRo2EGIj7wUUStY+vdJofLaT+t1hC1Hr39crP7rudUxG+9d12
	 RJfB5MWtbfRKo4+hTza5U31RyMR5nzpVt8vJGAISybYLVW1el4aehD0iUu1JzIKqryy8N
	 okX5tRdzmKZRWjaMZfg+7Fb8wht6OP0IDJAIqdsT4UC9tIQA/aLQGC5g/ub+pfzBXDg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Wu38FES6;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 33007606A31F;
	Thu, 31 Dec 2026 13:19:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Wu38FES6
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A43C61F000DA;
	Thu, 31 Dec 2026 13:19:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798723147;
	bh=+CjHGAAbBIEDDbUnhIUqf4BPrv8+2iuelPOPNaqxfEA=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=Wu38FES6D294xme7aywpvWXjNxsUVztPutijhAshydF3yjAkMLRH5n5lp6Kca2+Ba
	 axYUbyD0rr6gFRwufwQNVtmDo8OYrV0fXN8PdAGjxI1r7FUwgG7r6r+uAjVTBW7/Ea
	 EXuboji6Us5tPtK3+f/u4aP89BfNaHwuwuVYNl+MCeNp9UODX1X4HphpPgF4ks0y93
	 3ZPJWpyNsPNqW5dZBgMm8lHBIYk5xdtNjFp6asKtu3JPSok2iV3w360XSsYED220US
	 YFsHG5Il3ebypa9Ay5tI0zyvZ/5PekF/qKfEl2jy9VqaClF5TxRqhEHaPeGRSRf+KP
	 LYJVziLtFb44Q==
Date: Thu, 31 Dec 2026 13:19:00 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: Adrian Arjoca <ardox@axos-project.com>
Cc: Jiri Kosina <jikos@kernel.org>, Benjamin Tissoires <bentiss@kernel.org>,
 Srinivas Pandruvada <srinivas.pandruvada@linux.intel.com>,
 linux-input@vger.kernel.org, linux-iio@vger.kernel.org,
 linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3 0/4] HID/IIO: Support Shinetech ASUS HPD sensor and
 harden hid-sensor-prox
Message-ID: <20261231131900.381a36ca@jic23-hlaptop>
In-Reply-To: <20261230133840.35156-1-ardox@axos-project.com>
References: <20261230133840.35156-1-ardox@axos-project.com>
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

On Wed, 30 Dec 2026 14:38:36 +0100
Adrian Arjoca <ardox@axos-project.com> wrote:

The discussion on v2 and how to handle some of the values needs to resolve
before this can move forward. For now I'll just take a very quick look at this
version.  Right now the scheme really doesn't present the data accurately at all!

Thanks,

Jonathan


> This series enables out-of-the-box Human Presence Detection (HPD) on
> laptops equipped with the Shinetech ASUS FHD webcam sensor hub
> (3277:0059), such as the ASUS Zenbook S 16 (UM5606GA), and fixes several
> general issues in hid-sensor-hub and hid-sensor-prox uncovered during
> bring-up:
> 
> 1. Filter HID NullState out-of-range sentinels and fall back to Ordinal 1
>    fields when top-level fields report zero/invalid values.
> 2. Patch the 0-based enum logical bounds in the Shinetech 3277:0059 report
>    descriptor to match its 1-based firmware values.
> 3. Validate logical bounds, signedness, and alignment in hid-sensor-prox.
> 4. Initialize a default low presence threshold (1200 mm) on probe and
>    system resume when firmware leaves it at 0.
> 
> Tested on an ASUS Zenbook S 16 (UM5606GA) by verifying presence state and
> distance readings via /sys/bus/iio/devices/iio:device* across cold boots
> and s2idle suspend/resume cycles.
> 
> Changes in v3:
> - Patch 3: Clamp out-of-range NullState readings to attr->logical_maximum
>   for HID_USAGE_SENSOR_HUMAN_PROXIMITY (keeping 0 for HUMAN_PRESENCE and
>   HUMAN_ATTENTION) in both prox_read_raw() and prox_capture_sample(), and
>   update the commit message accordingly.
> - Patch 4: Use pm_runtime_force_suspend() and pm_runtime_force_resume()
>   for the system sleep PM callbacks to avoid redundant suspend/resume on
>   already runtime-suspended devices (keeping the runtime PM callbacks
>   separate since pm_runtime_force_*() are system-sleep helpers).
> 
> Changes in v2:
> - Drop the pending buffer locking patch (already addressed by Lee Jones's
>   "HID: sensor-hub: Serialise synchronous read teardown under data->lock").
> - Add Fixes tag to the Ordinal 1 / NullState patch and restore block
>   comment formatting in hid-sensor-hub.c.
> - Clarify in the commit message that out-of-range NullState readings are
>   reported as 0 in IIO read_raw and buffers.
> - Use guard(mutex), devm_mutex_init(), dev_dbg(), min(), early returns in
>   PM callbacks, and express sub-meter unit resolutions in mm in
>   hid-sensor-prox.c.
> - Use full legal name in From and Signed-off-by.
> 
> Adrian Arjoca (4):
>   HID: hid-sensor-hub: Support Ordinal 1 fallback and filter NullState
>     values
>   HID: hid-sensor-hub: Fix 1-based enum bounds on Shinetech ASUS HPD
>     sensor
>   iio: light: hid-sensor-prox: Validate logical bounds and handle
>     signedness
>   iio: light: hid-sensor-prox: Initialize default low presence threshold
> 
>  drivers/hid/hid-sensor-hub.c        | 384 ++++++++++++++++++++++++----
>  drivers/iio/light/hid-sensor-prox.c | 287 +++++++++++++++++++--
>  2 files changed, 600 insertions(+), 71 deletions(-)
> 

