Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798630916;
	b=kKECUFyhi8bnFEuTT8jQCl74dSMF5FugVxjQPaPljlA6MsFj0GtwfbOi7GAhYoJO1A+S
	 4SoJkyQMU9OBI2eQOAftnOgFmjW8grKJVsTCeH5Q2v/lQ41oszptLiquNwX6v9m4l53wV
	 bRfvvfbF3+JsAERlhxcJ9gm9iDF3czFHs5+HPiY7miYg7IyzYDWrp8DTAEKdc9kGPJyMo
	 KOI3vi9FF0Lb/pRoCgFXfKswjbinRmR0b//R76c+vbRqb7eXKApvQfRJx3KN/NT+LHHES
	 FbG4D9Pj7Po5pdJok73desXuuiI8E312EDriyANvaFmu+7JZWg7eqyWYSTUU8UuFAxA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798630916;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=RGRTDw1dTKejR2lenI+ncPr1XMZEVg4/KvoZ2Y99SEM=;
	b=QkB5iw02P+stISeUa39RvVCHy1czyijAhoCbC4zf0xmU5LQaQxwhs74gAz6iMyHAf+y5
	 Bos2c/KXDEmpMJd0nYPP31DYzIcue47No3J/2bmMunA2zIOdgImHcbSUbGh8An94vtffX
	 6ZsuuJrBFEOct4R6AVJWOsdDrHGWOIKARvG4CzusM/nHofndyCqjvPDW3a8kprIsBsV4M
	 +XbFi4xbMai4STaWZM3VPbbWEG3T7J6fXZ4yTlc67lIKHyGfLlU1ZYrv96eWYs6EoHa0S
	 5rsJq6WvCyHt//ZnHnOAm/bdHk3ZOk6IU9HX2YraqC9WC9Z6x42r1wO3dTJSFGNYr8w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=l2Ma16Gh;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D8786606A685;
	Wed, 30 Dec 2026 11:41:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=l2Ma16Gh
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D3BAC1F000DB;
	Wed, 30 Dec 2026 11:41:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798630916;
	bh=RGRTDw1dTKejR2lenI+ncPr1XMZEVg4/KvoZ2Y99SEM=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=l2Ma16Gh0RF7jIzx9pJsngW7EJlFRfz05989TZFog/8KVFMeAqfcmtEjK+jR0SMsI
	 nvtbaJEjkWh+PuKmYs1qCCYoQuntqgerCOIJwzxYbReliqgO8r+AGCA6LB+ptB6lXw
	 FAKEQroffzUmVpH05GqXdv8TKI95PiAxbYN3MxcQfXhlRMCtoQprXUG3g3LPwtc7Vf
	 wQ/y8McEUsAyHq7sRmGboXIUieL4bfSLgWY2HLgOPEL4kn/G3SlcMHFDJFqd0bbx+s
	 s98c4KvgfuY4psevEQCwXz0TqXmNW4scwREhKuNW2DPTb334YwoSHMDAYr42n5yKh+
	 5ikns93ZGC38w==
Date: Wed, 30 Dec 2026 11:41:48 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: Adrian Arjoca <ardox@axos-project.com>
Cc: Jiri Kosina <jikos@kernel.org>, Benjamin Tissoires <bentiss@kernel.org>,
 Srinivas Pandruvada <srinivas.pandruvada@linux.intel.com>,
 linux-input@vger.kernel.org, linux-iio@vger.kernel.org,
 linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 3/4] iio: light: hid-sensor-prox: Validate logical
 bounds and handle signedness
Message-ID: <20261230114148.69ab551d@jic23-hlaptop>
In-Reply-To: <20261213184806.39863534@jic23-hlaptop>
References: <20261210184910.14167-1-ardox@axos-project.com>
	<20261210184910.14167-4-ardox@axos-project.com>
	<20261213184806.39863534@jic23-hlaptop>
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

On Sun, 13 Dec 2026 18:48:06 +0000
Jonathan Cameron <jic23@kernel.org> wrote:

> On Thu, 10 Dec 2026 19:49:09 +0100
> Adrian Arjoca <ardox@axos-project.com> wrote:
> 
> > Proximity and human presence sensors can report out-of-range NullState
> > sentinels (such as 0xFF/0xFFFF) when no target is detected or the sensor
> > is uninitialized, and may declare either signed or unsigned logical
> > ranges.  
> Makes me curious as to what they return if the sensor has full range of
> the storage. E.g 8 bit or 16 bit?  Do they just not return the maximum
> value except under this condition?
> 
> > 
> > Validate raw readings against [logical_minimum..logical_maximum] in both
> > prox_read_raw() and prox_capture_sample(), reporting 0 to IIO read_raw
> > and buffered samples when an out-of-range NullState sentinel is
> > encountered. Respect attribute signedness and alignment using
> > get_unaligned_le*(), set the IIO scan_type format accordingly, and add
> > HID_USAGE_SENSOR_HUMAN_PROXIMITY to prox_sensitivity_addresses.  
> 
> What does 0 mean if it isn't an out of range thing?  I assume
> zero distance, so touching the sensor?  Superficially seems like
> lack of reading maybe wants to represented as a max value (within
> the expected range) in the buffer.
> 
> IIO generally doesn't carry status meta data because it would require
> significantly more storage. As such we don't have a great answer for
> corners like this.
> 
> We could define a convention for read_raw though of returning
> -ERANGE to indicate out of range values. That would need documentation
> and might trip up existing user space.

Seems like the best we can do if we don't want to surprise userspace.
However I'd prefer to get a view on this from Srinivas (can be on updated
code though!)

Jonathan


