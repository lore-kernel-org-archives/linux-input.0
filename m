Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797968186;
	b=u/8l01J8gGHYYTf/wDX6Ey6H/1DtE+fPN7Jg/ErCsFPMWBkSotbw7AHX+BF4sxgV5RFV
	 V/PVgaLiCYAZqCUJpyUn7lchLXJ7GVcbd2xeQB7kO4PYnHcnD1vxDv5wzHUQh13UWQ+Uh
	 RrBLqcVI8Uf5Qv119JPYgKcbi/8GHMdejwkva3azzvhjpizMvPLz+ZKexoXTPe8zOD5xz
	 AKjpa0G7YZl42wkmS62uGY0q9V7Hruqze8/FAX/JLQBCVxEW42KPoyDesph0lkuH/8g7l
	 3Puv5o66miPk+l3EKHs/fbcqUMEL+vbfsGXXQ0Bz8U3efGBPLOLNWa9U8yraV/3JWSA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797968186;
	h=Received:DKIM-Signature:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=9Zf/pRSzLZ1SQqyR7EBebDZxp46YXok5jUy0tFtsH+8=;
	b=UAW9jcPGZ5u7GyG5I80zVbn1gUO0SfAfo0MYgZCfGL9FENtinZYKJcy+ts/3mZXr3WM/
	 EN1F5ZJMWbvkgK3HieYjmJ6xMYmROrzNK3JJZurUUccRb/1/kv1yxORmYE2QyqTHQ+2P/
	 00P0jLqp++8XjxnG5hhXorMO6b/ZJo7T3jnfcQd8af5DOO2v1j/fRNr6RZu9BHWSro9SL
	 fJuTWmkZmKEzk2f9UJjpNH8nj07gTJUOcGsza/yHn4F2ZmqNYaSnuQZNVhmc35cAGbPxH
	 OpDZIYjOrTbOO62mPfcbfwH3PDOoJOqhTtYbG7Vy3V0YzdvTpjhkktP0msvY+M6Ixnw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=emHohFQe;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BAD63606A31A;
	Tue, 22 Dec 2026 19:36:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=emHohFQe
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2076E1F000D9;
	Tue, 22 Dec 2026 19:36:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797968186;
	bh=9Zf/pRSzLZ1SQqyR7EBebDZxp46YXok5jUy0tFtsH+8=;
	h=From:Subject:Date:To:Cc;
	b=emHohFQeYJI+p4mswApwdsds0InhHQlLoM1/piLRexfuyIo6/2+Iaxq36WyEPiwyK
	 ABXVjArGFis4B1DU3Y/mcMpsG9k/TsPfKn4/CAcna4aVN0JWIkXgFbdQ1JXEVNyIaw
	 FF1A2y43ukZVC6UQjN/AlMW16kusAzMTJiHK+BuPRlWbVcmbW6KHCJ0hu88rejFZhC
	 eYldr293c34cw53YXGvDPbrIojyxpDgzS2pJaaEGHEfGhzJTZoI6OtUc7YNuzeHrtI
	 uP/TWT4tN9rWZr6he0d77a80SP4+nOAbXfGSbYJmskrzHcqY+KGO9PPG72//8wFDys
	 zYno4c6sVAgRg==
From: Benjamin Tissoires <bentiss@kernel.org>
Subject: [PATCH 00/20] HID: bpf: rework the recent lifetime and locking
 fixes
Date: Tue, 22 Dec 2026 20:35:51 +0100
Message-Id: <20261222-wip-hid-bpf-fixes-v1-0-dae7bfb60e48@kernel.org>
X-Mailing-List: linux-input@vger.kernel.org
List-Id: <linux-input.vger.kernel.org>
List-Post: <mailto:linux-input@vger.kernel.org>
List-Help: <mailto:linux-input+help@vger.kernel.org>
List-Subscribe: <mailto:linux-input+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-input+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-input+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAA/yXMywrCQAxG4VcJ/7oBk4XIvIq46MykNi7qMPFSK
 H13UZeHD86GsO4WSLSh28vD7wsSyUAo87hcjb0iEfSgR1FVfnvj2SvnNvHkqwVnszxKrXIqgoH
 Quv0Aic6Xf8cz36w8viPs+wfX1SHydQAAAA==
X-Change-ID: 20261222-wip-hid-bpf-fixes-beeba1dd18c1
To: Jiri Kosina <jikos@kernel.org>, Alexei Starovoitov <ast@kernel.org>, 
 Shuah Khan <shuah@kernel.org>
Cc: Yifan Zhang <yfzhang23@stu.pku.edu.cn>, 
 Sechang Lim <rhkrqnwk98@gmail.com>, Xiang Mei <xmei5@asu.edu>, 
 Yassine Ouamer <yassine.ouamer@proton.me>, linux-kernel@vger.kernel.org, 
 linux-input@vger.kernel.org, bpf@vger.kernel.org, 
 linux-kselftest@vger.kernel.org, Benjamin Tissoires <bentiss@kernel.org>, 
 stable@vger.kernel.org, Alexei Starovoitov <ast@kernel.org>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797968183; l=3754;
 i=bentiss@kernel.org; s=20230215; h=from:subject:message-id;
 bh=Q4DKMi8kFrNNznyyTZx9YxOxWcFfo9qsFEmqykiHTEA=;
 b=ZKH4V0p1D2TQFzpw348zWcVu6yiLyO7tlZrHEi36/vl7gvvxsZ5/wi0jwjZsgpXFIOqmtWuzh
 8NZM2M4oXuOCskEApKijqP0xaWEK3PFBowdAGgd53e4UbbFZT+IkJ98
X-Developer-Key: i=bentiss@kernel.org; a=ed25519;
 pk=7D1DyAVh6ajCkuUTudt/chMuXWIJHlv2qCsRkIizvFw=

Over the past months, we have received multiple fixes on the LKML based
on static analysis of HID-BPF.

For most of them, something always felt wrong: we were adding a new
bandage on top of another mutex, overloading another one, serializing
things when RCU should be used. After a deeper analysis I came to the
conclusion:
- we were lacking tests for most of the submitted fixes
- the fixes fall in 3 categories:
  - SRCU not correctly handled (thanks Alexei for paving the way)
  - .event_data was not correctly allocated and freed
  - device lifetime was not correctly handled

Instead of going back and forth too many times with individual
contributors, I decided to take a step back and rewrite the fixes. This
series should fix all the issues found by static analysis, so I would
appreciate any feedback.

In terms of testing, I added KUnits tests, because selftests couldn't
reliably control the races between the states. You can run them through:

   ./tools/testing/kunit/kunit.py run --arch=x86_64 \
                                      --kunitconfig=drivers/hid/bpf

Yassine: I took some of your patches, they were fine. I did adapt them
to match the new states, but nothing fundamental.

FWIW, this work was heavily helped with AI, namely Claude Opus 5.5.

Cheers,
Benjamin

PS: I don't expect anybody to work over the holiday season, and I don't
intend to as well. So tests feedback can be delayed until January :)

Happy holidays!

Signed-off-by: Benjamin Tissoires <bentiss@kernel.org>
---
Benjamin Tissoires (17):
      HID: bpf: add KUnit tests
      HID: bpf: test hid_allocate_device() failing to set up HID-BPF
      HID: bpf: test the dispatchers on a destroyed device
      HID: bpf: test hid_bpf_unreg() and hid_destroy_device() in both orders
      HID: bpf: test a device event after attaching a program
      HID: bpf: keep hdev->bpf.srcu until the device is freed
      HID: bpf: walk prog_list under hdev->bpf.srcu in device events
      HID: bpf: keep the kfuncs away from a stopped device
      HID: bpf: test the device lifetime in KUnit
      HID: bpf: test the kfuncs on an unbound device in KUnit
      selftests/hid: test unbind and detach racing HID-BPF users
      HID: bpf: keep the registration reference until hid_bpf_unreg()
      HID: bpf: test that a registration keeps its device in KUnit
      HID: bpf: flag the device event contexts
      HID: bpf: allocate the device event buffer when the device starts
      HID: bpf: protect the device event buffer with hdev->bpf.srcu
      HID: bpf: test the device event buffer lifetime in KUnit

Yassine Ouamer (3):
      HID: bpf: don't copy a report longer than the device event buffer
      selftests/hid: test a report longer than its descriptor declares
      selftests/hid: test a device event on a refused report descriptor

 drivers/hid/bpf/.kunitconfig             |  17 +
 drivers/hid/bpf/Kconfig                  |  12 +
 drivers/hid/bpf/hid_bpf_dispatch.c       | 198 +++++++----
 drivers/hid/bpf/hid_bpf_dispatch.h       |  20 +-
 drivers/hid/bpf/hid_bpf_kunit.c          | 556 +++++++++++++++++++++++++++++++
 drivers/hid/bpf/hid_bpf_struct_ops.c     |  92 +++--
 drivers/hid/hid-core.c                   |  38 +--
 include/linux/hid_bpf.h                  |  27 +-
 tools/testing/selftests/hid/hid_bpf.c    | 324 ++++++++++++++++++
 tools/testing/selftests/hid/hid_common.h |  96 +++++-
 tools/testing/selftests/hid/progs/hid.c  | 121 +++++++
 11 files changed, 1363 insertions(+), 138 deletions(-)
---
base-commit: 2bab49aaaa1c97aa7bb5a8ba8cbf80d2019981f1
change-id: 20261222-wip-hid-bpf-fixes-beeba1dd18c1

Best regards,
--  
Benjamin Tissoires <bentiss@kernel.org>

