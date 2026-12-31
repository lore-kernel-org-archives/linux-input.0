Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798716574;
	b=nxEmmjCRAb2thmoRLJAxTeb328GADVUdS3ztb1fVVimouBmtxLCab3bgf5yipxcYdYEc
	 bIsm1Tps70J42iHiamtTk6j1R/eZFmUpmwuQCQLY9H0d3dZpNYHmRPbCj29p99r7UhV/3
	 mbA2LGGEZ+mhRDPWmuPyD6J4bPUZytA9zFvpqkCnqQI9X3y5NM/57T+iZ7tUZH4WLsunG
	 9sNh9i26Rp4HoKfLjrDP12QgdnD2pnnNwn4sW91GtMM9YM44cg45q4dZkCDNeZNgatp2N
	 dyOw0WUsrBebhpeIUKZEopIUOBIEx12DsKylLsN6rWiUx704YLMg1Qe8wt9qXeBTXSg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798716574;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=+0hv7xLLkYytjaxLBDwoHbHS0pcEK9s7zCpP5fzHqqA=;
	b=zcw5fVAGs28IMaIFPuHnpJj6zknUka+Np7p+oRqdASwIyzlCrZP546YSaIbloNdaTrhO
	 U0gjGGny05CLHTEMZdAcoxFiPsAX6IfddoRN7S0DL3tHeBdCtSzjKViRP8afTVSbh8Bb/
	 S7RB6PgK/seW9oBYoQn9NPNhFBh1ONbpKnjiFJpQfaKH1XxLxeKXWuwFSXKc6giNNBfv1
	 BlnoNDWvRtBJh7yJr0AWQWMRIkAs3cRB0oOTiQlU/M2QJJ7Zr9KFJT1y9UKUVptQk5P5u
	 ITNT/pwPlbR2vBprTaHF/PbeHR1QpI/YBiuNDTrK3ygOkEIyK8XUzvyR3X5cQlJIiUw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="HL12/gqa";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E9959606A31F;
	Thu, 31 Dec 2026 11:29:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HL12/gqa
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 645551F000DA;
	Thu, 31 Dec 2026 11:29:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798716573;
	bh=+0hv7xLLkYytjaxLBDwoHbHS0pcEK9s7zCpP5fzHqqA=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=HL12/gqaaoEoQ29ddQz+3B7GVkTqo5GVJOTzaBDv2nMkx3K1mzLOA6TMC3mWs9EnK
	 cYUjKeemJ4+Ea1bdhP79bsLQcMfkmz5KuI7iolHfQVTosh2qyOZk63iOYJS0g6Sa44
	 QjjPrL0qn22yimSfNY/GWdgJh+LA5nvA2S4fOVy35DhQnv1fTkIcCVzFNVvGyK1tjl
	 Y6CHxlm53L7MIyiymxbWbnUiSqEJRkiNDslap4pW72Bqt6Z+O7azlnfHspjXgF7XzX
	 IUdNbp0vOS7LcCPo1WWPl4xH59kJcEJWtuHu7kyX0e3al4nHdqpZCAs6SFfEVoEhTB
	 XHeDHAOKGl50Q==
Date: Thu, 31 Dec 2026 11:29:24 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: Adrian Arjoca <ardox@axos-project.com>
Cc: bentiss@kernel.org, jikos@kernel.org, linux-iio@vger.kernel.org,
 linux-input@vger.kernel.org, linux-kernel@vger.kernel.org,
 srinivas.pandruvada@linux.intel.com
Subject: Re: [PATCH v2 4/4] iio: light: hid-sensor-prox: Initialize default
 low presence threshold
Message-ID: <20261231112924.61c6db55@jic23-hlaptop>
In-Reply-To: <20261230131615.28714-1-ardox@axos-project.com>
References: <20261230131615.28714-1-ardox@axos-project.com>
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

On Wed, 30 Dec 2026 14:16:15 +0100
Adrian Arjoca <ardox@axos-project.com> wrote:

> On Wed, 30 Dec 2026 11:51:43 +0000
> Jonathan Cameron <jic23@kernel.org> wrote:
> > I'd like a bit more on how this device actually presents its data.
> > 1) Fixed frequency output of whether presence detected or not?
> > 2) Event on change of status e.g. 0/1 value (which should really
> >    be going via the events interface, not the buffer).
> > 3) Something else? (hysteresis based change detection and range 0-X values
> >    for example).  
> 
> I captured raw hidraw traffic alongside the 971-byte report descriptor
> on the UM5606GA (3277:0059) while moving in front of the sensor (distance
> between 344 mm and 650 mm, below the 1200 mm low threshold):
> 
> It is closest to (3); a continuous multi-field Data Updated stream,
> not a standalone 0/1 presence event:
> 
> - Feature Report ID 1 reports ReportingState = All Events (0x0841),
>   PowerState = D0 Full Power (0x0851), ReportInterval = 100 ms
>   (MinimumReportInterval = 50 ms), distance sensitivity = 0 mm,
>   THRESHOLD_LOW = 1200 mm (with MIN = 50 mm, MAX = 6000 mm), and
>   head-orientation sensitivities (az/al = 10, roll/pitch/yaw = 20).
> 
> - Input Report ID 2 (43 bytes) carries SensorState (0x0201), SensorEvent
>   (0x0202, consistently 4 = 0x0813 "Data Updated" in this capture),
>   global boolean human presence (0x04b1), global boolean human attention
>   (0x04bd), global distance in mm (0x04b2, 0..65534 mm, unit exp -3),
>   plus three Ordinal logical collections (1..3) tracking up to 3 targets
>   (distance, attention, head orientation angles, correlation ID).
> 
> - Unused Ordinal slots emit NullState sentinels: 0xFF/0xFFFF on unsigned
>   fields and logical_max + 1 on signed angle fields (e.g. 91 for
>   -90..90, 181 for -180..180).
> 
> - Timing: while distance/head pose were changing, asynchronous Report ID 2
>   updates arrived at a steady ~330 ms cadence (~3 Hz, likely the sensor's
>   internal CV frame rate) rather than the configured 100 ms interval.
>   During the first ~1.5 s when distance stayed at 650 mm and angles were
>   nearly static, no standalone asynchronous report fired (only cached
>   echoes from synchronous reads).
> 
> - In this trace a second person also briefly appeared in Ordinal 2
>   (691-791 mm, attention=0) for ~1.6 s before returning to NullState,
>   while global presence and attention stayed 1 throughout. I haven't yet
>   captured a presence 1->0 crossing past the 1200 mm threshold, so I
>   can't yet confirm whether the firmware adds hysteresis on 0x04b1.
> 
> So from the device side it continuously streams distance and presence/
> attention state at ~3 Hz when active, which fits the existing buffered
> proximity/attention channels, while THRESHOLD_LOW controls the internal
> presence boolean (0x04b1) computed by the firmware.
> 

Good info, thanks. So that presence boolean should probably be conveyed as
an event whilst the data output goes through the buffered path (or sysfs).

The 3 targets part is trickier.  That perhaps maps to 3 channels with appropriate
events on each?  Possibly multiple channels for each given different types of
measurement.

The presence of data on only some of those channels will have to use those
special values.  Those are odd and we need to somehow let userspace know about that.
Two options come to mind.

1. Much discussed but never implemented - add meta data channels. The problem there
   has always been how to describe the content in a generic way.
2. Extra sysfs attributes for each channel to say what the 'no data value' is .

I think 2 works better for this given they are fixed values.
in_distance0_nodataval or something like that?  Name subject to discussion.

Jonathan

> Thanks,
> Adrian

