Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797988319;
	b=tsQmPNQplgchFBU3oBIt9P3LS0FGi0Yl8LksDlXgM40oqSUKFViAz96dHqDPRTvBP8C+
	 LWsKdW8NsdHNx0oEO58KVOzrkDnKdwgs3abdzyvAKPbQ409JvVNdlO6x+aSXgUzYhO7ez
	 oevh9F9Hb8CtVrXQUYFYhO8FA9oc7BUJKy0WwxDaY2dm5CEdhG1Hr6OvvLCiovuG5pp1Z
	 i8DWhF5hew26zXugT5Yy4t6FkXkDAiVye9vF2S55LFtw4QpuEdYvH6NZA8zbKUaRBfNeZ
	 raTBZTLcdcEyWA+bek4hhWjKzF0xsOrJx6E5pVyUweR47Z0vTPN7wKK7CNgiPbZz8KQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797988319;
	h=Received:DKIM-Signature:Content-Type:MIME-Version:Message-Id:
	 In-Reply-To:References:Subject:From:To:Cc:Date;
	bh=qYRx/elYPdlPc8n848TWJ5sNBnoE4Pik9Fay1yIpmJ0=;
	b=Xf6gLxHraPoYKFpbUKdNJyvl3FtfY7HELzv2xrQOXBBUhCoMElzLkGoZdNnMRfjW3NI5
	 ei+rWh9o4iReRp3xcP+XQBu8EHIPniBE7pO6gt/gah7+xWrv8RbEM/jR5at6/lEd/YoPP
	 1G6yFvNW4jdJBy4jaVdBQJPkfIEbC/KzO1JkFW5+Nts+y33lR5XT+3j2lI27L/LNCT8uI
	 WMxLMVYMi7CvGLqF4I7KFSsTnzW7Pf88fauUSxlpZqoFYl4ynuefW/ftxwVn/3CbUVgN1
	 qkWQ4WDvQPn8WESzj4KYlAC+Ixon0NTEzU8082QMK5el9dz9lQycfXSJx8SS+VS0GWA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NsjDD9Yy;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F1211606A31A;
	Wed, 23 Dec 2026 01:11:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NsjDD9Yy
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 92EA61F000D9;
	Wed, 23 Dec 2026 01:11:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797988318;
	bh=qYRx/elYPdlPc8n848TWJ5sNBnoE4Pik9Fay1yIpmJ0=;
	h=In-Reply-To:References:Subject:From:To:Cc:Date;
	b=NsjDD9YyBldx7y7v55X84B0Yk8v7YOE2sFoOnpVLnxMr4pY9gaKiXnxipETzfRKcD
	 oCsyKVuhyr2Rwl5u7fajMxtDK6GAy/omfcRba7CSideRZQ9jKYFbCoNX6I5pD3yfxZ
	 GjXhFxEUn0TDjCtqHfRp7rhCtRKtTs67WImvudk4o+AigWWWp5qA6+Ph5L1tYqq+gL
	 cJN3wii/pLRV9aFE0SdfoJJpY3Xj4RIw0e+Q4BXwsvt93wkSXgmu4AnG1G07z0UKrA
	 inWfn20dDCJf8sm+N7lUjnK08wQwUr6LLsGForChwTtVbZxp6yK+of3HZFA7C8tEvC
	 tE0VbhsmrcUqQ==
Content-Type: multipart/mixed; boundary="===============4405417104249852066=="
X-Mailing-List: linux-input@vger.kernel.org
List-Id: <linux-input.vger.kernel.org>
List-Post: <mailto:linux-input@vger.kernel.org>
List-Help: <mailto:linux-input+help@vger.kernel.org>
List-Subscribe: <mailto:linux-input+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-input+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-input+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Message-Id: <f54fd0ac4caafb74b22993a1f94900d7fb83eef18b0b8abb95a056267693db22@mail.kernel.org>
In-Reply-To: <20261222-wip-hid-bpf-fixes-v1-11-dae7bfb60e48@kernel.org>
References: <20261222-wip-hid-bpf-fixes-v1-11-dae7bfb60e48@kernel.org>
Subject: Re: [PATCH 11/20] selftests/hid: test unbind and detach racing HID-BPF users
From: bot+bpf-ci@kernel.org
To: bentiss@kernel.org,jikos@kernel.org,ast@kernel.org,shuah@kernel.org
Cc: yfzhang23@stu.pku.edu.cn,rhkrqnwk98@gmail.com,xmei5@asu.edu,yassine.ouamer@proton.me,linux-kernel@vger.kernel.org,linux-input@vger.kernel.org,bpf@vger.kernel.org,linux-kselftest@vger.kernel.org,bentiss@kernel.org,ast@kernel.org,andrii@kernel.org,daniel@iogearbox.net,martin.lau@kernel.org,eddyz87@gmail.com,yonghong.song@linux.dev,mason@kernel.org,ihor.solodrai@linux.dev
Date: Wed, 23 Dec 2026 01:11:56 +0000 (UTC)

--===============4405417104249852066==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

> selftests/hid: test unbind and detach racing HID-BPF users

TL;DR: Commit message only, not a bug: the new selftest's description states
the RCU/SRCU mismatch and unbind race in present tense, though earlier patches
in the series already fixed them.

> selftests/hid: test unbind and detach racing HID-BPF users
>
> Add two tests for HID-BPF users racing the device or their own detach:
>
> - A device can still be used through hid_bpf_hw_request() while being
>   unbound. The unbind must not complete before the answer.
>
> - dispatch_hid_bpf_device_event() walks the programs under RCU, while
>   hid_bpf_unreg() only waits for SRCU readers.
>
> Signed-off-by: Benjamin Tissoires <bentiss@kernel.org>

This isn't a bug, but the second bullet describes the RCU/SRCU mismatch in
the present tense.

Earlier in this series, 626874092de5 ("HID: bpf: walk prog_list under
hdev->bpf.srcu in device events") changed dispatch_hid_bpf_device_event() to
use guard(srcu)(&hdev->bpf.srcu) and list_for_each_entry_srcu(), so at this
commit the mismatch no longer exists.

Could the bullet say this was the old behaviour and that the test checks the
fix, for example by naming 626874092de5?

The first bullet has the same ambiguity.  Since 293e68071fc8 ("HID: bpf:
keep the kfuncs away from a stopped device"), hid_hw_stop() calls
hid_bpf_stop_device(), which clears bpf.started and waits for SRCU readers.


---
AI reviewed your patch. Please fix the bug or email reply why it's not a bug.
See: https://github.com/kernel-patches/vmtest/blob/master/ci/claude/README.md

CI run summary: https://github.com/kernel-patches/bpf/actions/runs/51210592659
--===============4405417104249852066==--
