Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797284249;
	b=MfUXdVPJNAAOfF+EnW2RWYk5aRTMOcVgnX3vxSrJXIfQGhTUj0kD2/TYphnHtCoXQFva
	 xIyqxoWqD0ABfEZx4cDo/eV8yL+nBOQNccQTwOheUlxmkbgLGBJZQqT3G4Pfb017YO6mG
	 mqVdbSZiUuaKKHLw0w9rwsQol9DWHOtRWh7rxiPAXCJEIOVNhmZs7VD1xCZzClx5KNSxK
	 jh8biBU3O8sUyS6gzy1153HdZCRhAZyYKNe3wJq4yi7oG+xUCIt7XlYuefQ8Je+Ro73ge
	 smk6tx5HFAbU64ORD5JbH8Aw1kP+Ta27C0YpByFqsTwL1DbJ7171TQ5HAoFrFVvS4Wg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797284249;
	h=Received:DKIM-Signature:Date:From:To:cc:Subject:In-Reply-To:
	 Message-ID:References:MIME-Version:Content-Type;
	bh=uzZywIt7zTkzSjIc3qGvVo6SmmLOPew5SZGfd46eDpo=;
	b=sCmV4OwA3UciUfN2JD206MMCM7qlmYBgzzI/wHksyyh5BcDUHXCDgPi/6QVi+FkiR5dh
	 1SEJinU0VfbMNSoavnsLqkUXhwVPiDzsAlHqDH5W8mk9QlT2uQD2XANdNWzU5MIAra++H
	 kfbZg81Q2k4RSDWHb8kM2w1crQzBReKjb+NoGEn/TqX3Fg1KX+snWcut0+2Dt9hNSvDLR
	 F6cZLM+r1WSPsn1f6wSAqP68UlP0XmjdNcFWgfbagI7VxdZKX4tVOBgO2ZWvQkiU7u7pd
	 O9WUq4vPY/Vp/r39IiLDk/O7BEuxNQJKRkuOtPk/X5rjlWD3qk2qJlr99KV4LDrY8kQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TU+C0VmJ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BABAE606A684;
	Mon, 14 Dec 2026 21:37:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TU+C0VmJ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0859E1F01568;
	Mon, 14 Dec 2026 21:37:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797284249;
	bh=uzZywIt7zTkzSjIc3qGvVo6SmmLOPew5SZGfd46eDpo=;
	h=Date:From:To:cc:Subject:In-Reply-To:References;
	b=TU+C0VmJdhykNtgofQu6p0Ll9IBLOU86R//xzOAxstlLdDEBP2LX3B0w9IxVKVhuR
	 vQ8XwxXMwC60c27G2hFGS2q8HHNTE6IpGO2tOBAD7WhUSpizUUCL5yIXsFam/fGY4l
	 hWilsUZrjV5V0JnY0RghG/6Znay+QI1Ym5DbUCMDZEvma5b0WNQo2K2O0s5g3tCUCK
	 zPiCOKYCxO7f027cvyB2vgIRRu0kwJAm6KcWFeFJ/IWLgf3o2jpEgQzKSxt97uEK5Q
	 Xmp3fTCSUK3n3im8jdYych/fE1uIosTLcvQO5UqprzDLz20PgNQTN5jf9rJ2ktIPoL
	 UfM4SWvA9/mLw==
Date: Mon, 14 Dec 2026 22:37:26 +0100 (CET)
From: Jiri Kosina <jikos@kernel.org>
To: Siarhei Vishniakou <svv@google.com>
cc: Dmitry Torokhov <dmitry.torokhov@gmail.com>, 
    Benjamin Tissoires <bentiss@kernel.org>, Ping Cheng <ping.cheng@wacom.com>, 
    Jason Gerecke <jason.gerecke@wacom.com>, 
    Peter Hutterer <peter.hutterer@who-t.net>, 
    Jason Gerecke <killertofu@gmail.com>, Jonathan Corbet <corbet@lwn.net>, 
    Shuah Khan <skhan@linuxfoundation.org>, 
    Randy Dunlap <rdunlap@infradead.org>, Henrik Rydberg <rydberg@bitmath.org>, 
    linux-input@vger.kernel.org, linux-doc@vger.kernel.org, 
    linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3 0/3] Input: add ABS_TWIST and support it in HID and
 Wacom
In-Reply-To: <20261203021005.1106826-1-svv@google.com>
Message-ID: <orpsqq4r-85s0-1749-s032-588409n069r9@xreary.bet>
References: <20261203021005.1106826-1-svv@google.com>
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

On Wed, 2 Dec 2026, Siarhei Vishniakou wrote:

> Some styli can report rotation along their long ("barrel") axis,
> commonly referred to as "twist". While the HID specification defines
> this usage as HID_DG_TWIST (0x000d0041) in the Digitizers page, there is
> currently no corresponding evdev axis code to expose it to userspace.
> 
> Because evdev has no MSC_SCAN equivalent for axes, drivers and OEMs
> currently work around this by mapping stylus twist onto unrelated axes
> such as ABS_Z or ABS_RZ. As a result, userspace input stacks must
> maintain device-specific workarounds to know which axis carries twist.
> 
> This series introduces a dedicated ABS_TWIST (0x1d) axis for single-tool
> devices such as styli and wires it up in the HID subsystem:
> 
> 1. Input: Define ABS_TWIST (0x1d) in input-event-codes.h, add its name
>    to hid-debug.c, and document its semantics in event-codes.rst.
> 2. HID: Map HID_DG_TWIST (0x000d0041) to ABS_TWIST in hid-input, compute
>    its resolution in units/radian, and add KUnit test coverage.
> 3. HID: wacom: Report un-offset pen twist on ABS_TWIST (zero at top/-Y)
>    while keeping the shifted ABS_Z axis (zero at left/-X) for backwards
>    compatibility with existing applications.
> 
> v2: https://lore.kernel.org/linux-input/20261126024337.4168845-1-svv@google.com/
> v1: https://lore.kernel.org/linux-input/20261110020632.4003499-1-svv@google.com/
> 
> Changes in v3:
> - Patch 1 (Jason, Peter):
>   - Clarified docs on how to properly handle restricted angular ranges.
>     Also explained that asymmetric ranges are acceptable.
> - Patch 2:
>   - No changes.
> - Patch 3:
>   - No changes.

Added Dmitry's Ack (from v2) to 1/3 and applied to 
hid.git#for-7.5/abs-twist, thanks.

-- 
Jiri Kosina
SUSE Labs

