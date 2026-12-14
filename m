Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=87.98.139.208
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797251587;
	b=ibNF0yHH5RlGM5QPOyloyQMRI+WVsp/mOowTmGNu0sJRI6b1/J4AkyXlabsHjImtcrMg
	 LXgkszQenHfrnPiIs5RBWZwHoMiVQo4zbjcZgeH6QzYNju2aSAbhjVqQPPtskLdvD16ib
	 u3GpoCddWAjkqkhQx0NjQl+QnqOrNi9oR32L2/2L/VFLXn3vVanA+cBNd2JSEGUOeF9dK
	 5CNZcb78bnPxKd812/wFiFS7QGjFD1JT1B1qu4ay/jRwUq2C08nRP4FL6X//gPeUYZ3bF
	 NSh6ZZ4sUzC10ikvuuh0XkJGDrM0xkZUK9dgHO6UONO5h/9sRg87QF5kudBDuncb0pQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797251587;
	h=DMARC-Filter:Received:Received:Received:X-OVh-ClientIp:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:x-ovh-tracer-id:X-VR-SPAMSTATE:
	 X-VR-SPAMSCORE:X-VR-SPAMCAUSE:DKIM-Signature;
	bh=qNfWQErDhy1wgwuVpF9A4bFP114TEZ5jmzyhWeoqR9c=;
	b=JLN4QNCvZjrbm/tuVrn2CymFkeNwmxkCxA5OcCEOY0YoweqbR9SVHVaiLRXPs0jwm8zn
	 Smr/APlKtGVVEhrhxPZwIXABcWoFCMPQ7fELujYbkWnQc+GrDv4Hncqr8a+M2rJ7Pt5MJ
	 vQy/7bh9m6FqGkeARxgjtUzYOB/omnCbbCG4VDi1A7cvgMeh3pjQdsDeAVnm9fm0ZuUMY
	 B2DsQwbF/bLkMxtCnVk8O1Sr93zGrjcZN2pNXO5eaD4nFQkPzZByeZFl1qA+5bOCvRW9u
	 6k6W1HXpP6QYqOiqUM35IPyxUhuLL5l/Hi/EPYeCvkcaN9oQDnb98DIZ539YBZVbUGg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=axos-project.com;
	spf=pass smtp.mailfrom=axos-project.com;
	arc=none smtp.remote-ip=87.98.139.208
Received: from 16.mo582.mail-out.ovh.net (16.mo582.mail-out.ovh.net [87.98.139.208])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A81E2606A31D
	for <linux-input@vger.kernel.org>; Mon, 14 Dec 2026 12:33:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A81E2606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=axos-project.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=axos-project.com
Received: from director8.ghost.mail-out.ovh.net (unknown [10.110.43.150])
	by mo582.mail-out.ovh.net (Postfix) with ESMTP id 4jp02L6NV9z5xCf
	for <linux-input@vger.kernel.org>; Mon, 14 Dec 2026 12:32:58 +0000 (UTC)
Received: from ghost-submission-7ccd8bbbb6-fwrcm (unknown [10.110.178.59])
	by director8.ghost.mail-out.ovh.net (Postfix) with ESMTPS id 6AD32C0DE8;
	Mon, 14 Dec 2026 12:32:58 +0000 (UTC)
Received: from axos-project.com ([37.59.142.109])
	by ghost-submission-7ccd8bbbb6-fwrcm with ESMTPSA
	id XJfsDfrhH2u5KzUA9To6vQ
	(envelope-from <ardox@axos-project.com>); Mon, 14 Dec 2026 12:32:58 +0000
Authentication-Results:garm.ovh; auth=pass (GARM-109S0032556fe6e-ef57-4769-9449-22775aae72d4,
                    EC41BADA061CB7C1022A73FD914CFC8E104BB868) smtp.auth=ardox@axos-project.com
X-OVh-ClientIp:185.13.180.223
From: Adrian Arjoca <ardox@axos-project.com>
To: jic23@kernel.org
Cc: ardox@axos-project.com,
	bentiss@kernel.org,
	jikos@kernel.org,
	linux-iio@vger.kernel.org,
	linux-input@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	srinivas.pandruvada@linux.intel.com
Subject: Re: [PATCH v2 3/4] iio: light: hid-sensor-prox: Validate logical bounds and handle signedness
Date: Mon, 14 Dec 2026 13:32:49 +0100
Message-ID: <20261214123249.48423-1-ardox@axos-project.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261213184806.39863534@jic23-hlaptop>
References: <20261213184806.39863534@jic23-hlaptop>
X-Mailing-List: linux-input@vger.kernel.org
List-Id: <linux-input.vger.kernel.org>
List-Post: <mailto:linux-input@vger.kernel.org>
List-Help: <mailto:linux-input+help@vger.kernel.org>
List-Subscribe: <mailto:linux-input+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-input+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-input+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
x-ovh-tracer-id: 16283327406006790741
X-VR-SPAMSTATE: OK
X-VR-SPAMSCORE: 0
X-VR-SPAMCAUSE: dmFkZTGIV01KA/tcuqXMsTq+DM7ZhmSaBWP125RWQmbWSu5j1m2wBDqXVxvHo8496zJwwjhfkc2g16JU7ozXonQof3OvXDFFWsGqW1+SV84JkeWt+ssEnCLJZEd3Act84h3OVHRomJtau2GC9viNmDM7MLvEYLp/VVYs7QJHFYut6NSF/aauhjO6UAO017Q+51h0aR9f9/qP42hpZSIB1Ozwc+OlM0aeo4s+ZpGKoB2aszVUzx9rs0kIJhd1oLi/CcufRD1w3ISZxnd9yvFQqgyPsWd0CGQeeOYVW4iYrrBIaUr/CqyeRh8AnLvtQk/6+bxz4YpB6DoyKcfKqm8cMh2AjFA7Bw4rZ1KUeaHIbo1JxHNlc/zpvW/ClPcpuAKLBkfK4s0g4vttL4NhFxh6xt1rOpmCyysrJzN3A2Ow5MbSA+0aA+C7SySCzlBSisMampihXzwINQGcIuCgPJvbqyNizqTeAdPXfNH0Ig8GTONjEorap12fnWVgeglV6CWbzmFF2LHSC+oR3VAih81Fuu0UsKS3wgnXD9TwAaHH0oCNIPxMn5ttZAUjmGWCS0Fl6XmYPpL5iRUyPfohjZJQQRW+KheedC9hwnMPc1CPjgXkeYi3jwDwww1nHb2WBJEiTMIwsnUgEfG3n/cnasHo3gGpQJvogqOqE4eGLYWXPmdWebRfRw
DKIM-Signature: a=rsa-sha256; bh=qNfWQErDhy1wgwuVpF9A4bFP114TEZ5jmzyhWeoqR9c=;
 c=relaxed/relaxed; d=axos-project.com; h=From; s=ovhmo-selector-1;
 t=1797251578; v=1;
 b=nsssyvB2KRQtaGp2jjcoFR4xPqVcAZoHK8KS+XsFpZlUJPlQaFHQcFJbUsx3ecPM7fKmbjfx
 CG8lZvpBLpd6ThhpcrroVTQSYRD7J7XH6EoFpGSHUbVVAouM50kaK+xqGnymYn3xZRGBxdnMsVy
 k3Me4Pu7kMtQgtk7adPUKFZid/SC2sF6BJzW9pqD6Za+Z58SQNvXtpEWuMwdsw95XUmn42MRZiV
 HVdHjxx4LTadXaq1tL0KJMEKNAY91KDpmpswwfzhmlnGOzp6Jm0Foi0sT9HfjudeuOTKoKQuu2m
 ec0E7Y5/8yPrcgWcsgYL4o544juRo+F19ahsYQr3ydBvw==

On Sun, Dec 13, 2026 at 18:48:06 +0000 Jonathan Cameron wrote:
> > Proximity and human presence sensors can report out-of-range NullState
> > sentinels (such as 0xFF/0xFFFF) when no target is detected or the sensor
> > is uninitialized, and may declare either signed or unsigned logical
> > ranges.
>
> Makes me curious as to what they return if the sensor has full range of
> the storage. E.g 8 bit or 16 bit?  Do they just not return the maximum
> value except under this condition?

Per the HID specification, fields with the NullState flag intentionally
narrow their declared logical range (e.g. 0..1 on an 8-bit field so 0xFF
is out of range, or 0..65534 on a 16-bit field so 0xFFFF is out of range)
specifically to leave room for out-of-range null sentinels. If a sensor
declares the full storage range (0..255 or 0..65535), every possible value
is within [logical_minimum..logical_maximum], so prox_value_in_range()
always returns true and leaves the reading untouched.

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

Good point. For HID_USAGE_SENSOR_HUMAN_PRESENCE (boolean 0/1) and
HID_USAGE_SENSOR_HUMAN_ATTENTION, reporting 0 for no target makes sense.
For HID_USAGE_SENSOR_HUMAN_PROXIMITY (distance), 0 is indeed misleading
since it implies a target touching the sensor.

Would clamping out-of-range NullState readings to attr->logical_maximum
for HID_USAGE_SENSOR_HUMAN_PROXIMITY (and 0 for HUMAN_PRESENCE /
HUMAN_ATTENTION) in both prox_capture_sample() and prox_read_raw() be
acceptable? That avoids breaking existing userspace with -ERANGE while
keeping the distance reading semantically consistent ("out of range /
max distance").

Thanks,
Adrian
