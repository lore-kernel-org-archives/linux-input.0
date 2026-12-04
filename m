Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796416667;
	b=z57/TI3NkalQBR4tBEElCEvt0YqwlxC+7KOKPh/lqkEZd3srffe1pPtfkw8ZRlmN6qWq
	 cbS0jf49MZuWSEYPP11pPSUivi+HVfL4dHKBjFGdOMB+VnXdDYQH08OrmpOjYTe6NOcZF
	 mmxtZ1NaZC0WDY7dDTRXO13oWR9G1w3aqpEfRE0qvRndNYFbDsFZIsBpq8tRb1JsexvBO
	 i3DTu8Vbzc25Hsz3+psI9z1Sk9yqDmC/1/ewpl+p9pJ9WCWkUa308M0stbIGd30rN9h8P
	 meYY8wtugCuE7Ww0bGHUCr9nRVS/gijli3AuM2LAgrZuOdtgb8KSi+Rfv9j0B5GVnfw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796416667;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=RsYnBHd0KlGtwkeVE8w0XQxHhtkwv1Gkel+NsRvKXU0=;
	b=qf697uOaJJ1Qen6jhv7Myzj/tuLJpx2NNMNwXaimuYDYYHf7afw3Laso3LrhZrIG2HDe
	 ihh0RNpNRpE4/gi/A/sjRkTZpd9HnE9UTr09fkaTPiN2Xdqy2+mGuxAdN+D/dZl96oDcm
	 y5IAqF9/tP59Ok0zrOBOW9qLlG1qKT/Ik1WHH2VOJMrCclz1mwLfnkZJIzuX84tlszFjv
	 OPxHepf5kExKEtMaRUKKZNhfXPZFuHiKwrzqIgS7dT1nWxRzdKpnsgQ4ri18XPY3DGbSM
	 iTgqGR9j9Wn/UhpmqN7ZCkOE6LUrUqIoxytlDl9kFX7nwwbwMT4d99Qck3MyrbNYHRA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="BOO0yc/O";
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CECE8606A322;
	Fri,  4 Dec 2026 20:37:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BOO0yc/O
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796416667;
	b=v6xZVld89nCpvYLVqp6H542Kwr1wm0X7UudrwUXV9ghnKbxkdmWnSOF9elPcNJInQ5ef
	 Sbpq4d6Bcl0m5cWa/pkjTOPfkLT4xkJO2ieZzfyrPUuqv4B+/JR2PdJOkvbtjUdGuzRkb
	 hCZPnR0uepcCSxYWmWa/7iQ5MgG0GuprmPoGfCrin8xkZ904NG7mph00OMAlzu2KLf4do
	 nbHA2KB20VFKp6geSJx6CSbtKzKxvG7StNdCY9CTHpRLM65EVv7x8QvYo5RNeB3BDARoA
	 lzPkS5a27eTC6BbikpgAeHvF7zn2QZzL71MAWz6bL2r7bErCenE3FEUxfrHZnwcoEeg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796416667;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=RsYnBHd0KlGtwkeVE8w0XQxHhtkwv1Gkel+NsRvKXU0=;
	b=m46WrJ+0QlLUt9xJXkS8t4UkUYdn0Hxz6E6JRXN2V+m3SuYsKG4nXZhwK2FT1E/A+fp0
	 beMFYA74LhB12iGSPhkf0WnYJ0aJhMQMc3ako7eITWw4H6xnI3pB/xiGCG6z0KDNikZzj
	 MHYn8xEfyqqQaSIGDgK0vwoDiYppMJfkCWn5vg7KWGpB+DUYfkS7XZ5EVWybr2jHGNkp8
	 yLwPblIP6l/unESPDTIY6V2jHVyBxCD6Sh8GT3mwXSFYfQN+okQSJ4TTjwgQ6N2N0OlSl
	 sOltiI5YisC+JAArwyT8h77+FulBvsGZpdivrmu7lG+mhyGBFZACK1T29OPGTV/S2Lw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id DA2CA1F0093B;
	Fri,  4 Dec 2026 20:37:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796416667;
	bh=RsYnBHd0KlGtwkeVE8w0XQxHhtkwv1Gkel+NsRvKXU0=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=BOO0yc/OgYUA8Mt0O8VZ1QX4RGv9zEV0WW+GPCcFf/6P2m9pPRMadCmvnWyK4gKp7
	 t629+Ygr4SaWysPqPY2cIas8b/HE6uOF2913aKWqzK1yhGUr0cwfRu2M4nUS4JWzvF
	 jf6N72t/s3W70oMKBdSRyvEhiLAnQWKLyAv6B1a5C+MURH+iBuz+G6yusXtt+mrzJI
	 w9/WohiE3U/EqoPedHXoGyFoj5QQihemh0az1J6JO51tAmhEBcvHoEnUgT+aIloPUX
	 ryghqiP5CM09/VFF741EPqF5W5sV9idSF6bFVCr9tuQ9QpYRlQUdj7cBwhc8ReJT4l
	 8MuthNW94mZRg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 6D52F50036;
	Fri,  4 Dec 2026 20:37:46 +0000 (UTC)
From: Yassine Ouamer via B4 Relay <devnull+yassine.ouamer.proton.me@kernel.org>
Subject: [PATCH v2 0/4] HID: bpf: two fixes for the device event buffer
Date: Fri, 04 Dec 2026 21:36:54 +0100
Message-Id: <20261204-hid-bpf-event-buffer-v2-0-188e8e960231@proton.me>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/4WNQQ7CIBREr9L8td/Qgli78h6mC6Efi4nQACWap
 neX1gO4meQlM/MWiBQsReiqBQJlG613BZpDBXq8uwehHQpDwxpZl8DRDqgmg5TJJVSzMRRQsIt
 oxVmyVmgo0ymQse/99tb/OM7qSTptX1tjtDH58Nm9ud56fxS5RoYnTlxJTS3n8joFn7w7vgj6d
 V2/co54KsoAAAA=
X-Change-ID: 20261202-hid-bpf-event-buffer-40948476084c
To: Jiri Kosina <jikos@kernel.org>, Benjamin Tissoires <bentiss@kernel.org>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Shuah Khan <shuah@kernel.org>
Cc: linux-input@vger.kernel.org, bpf@vger.kernel.org, 
 linux-kselftest@vger.kernel.org, Yassine Ouamer <yassine.ouamer@proton.me>, 
 stable@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796416619; l=2999;
 i=yassine.ouamer@proton.me; s=20261202; h=from:subject:message-id;
 bh=FKXHZ7BZNnUCHSlQFbYpZbX4511uI+Cd8Q6EcENdg6M=;
 b=ouRImI7KoZXGbOwvyfXuc77zkvPw4oOLoi+Pu1HMXRjc3yMqqvj9akvVKOokrAF5A6vuhdhIE
 z7QxsmQESWIDRAepBmwqeLOTdOb66tj3Jjpsw2eiIV7nw7DUbJCOGfS
X-Developer-Key: i=yassine.ouamer@proton.me; a=ed25519;
 pk=gkJ91ZESe2vybH06g6rhwkRKLj/Uh2p1mvCXczI4azU=
X-Endpoint-Received: by B4 Relay for yassine.ouamer@proton.me/20261202 with
 auth_id=1727
X-Original-From: Yassine Ouamer <yassine.ouamer@proton.me>
Reply-To: yassine.ouamer@proton.me

Two bugs in how dispatch_hid_bpf_device_event() uses device_data, both
from 658ee5a64fcf ("HID: bpf: allocate data memory for device_event BPF
programs"), each fixed with a selftest that fails without it:

- a device whose own report descriptor is refused gets a 0-byte buffer
  (ZERO_SIZE_PTR) when a struct_ops with both a report descriptor fixup
  and a hid_device_event hook is attached, kept after the fixup's
  reprobe, so its first input report oopses (patches 1-2). Found with
  the Apple Siri Remote (4th generation) over Bluetooth LE.

- a report longer than the device's report descriptor declares is
  copied whole into a buffer sized from the descriptor: a slab
  out-of-bounds write with the device's data (patches 3-4).

Tested in a virtme-ng VM (QEMU, x86_64) on hid/for-next 47d0d5ce3cfc,
with the HID selftests' config and KASAN: tools/testing/selftests/hid/
hid_bpf passes 52/52 (2 skips, as before) with /sys/fs/bpf mounted;
without the fixes, the new tests oops and trigger the KASAN report
quoted in patch 3. Not tested: the hid-tools test suite, and the
patched kernel with the real device (its HID-BPF program avoids the
first bug by attaching the report descriptor fixup before its other
hooks).

The analysis, the patches and their commit messages were written with
an AI coding assistant (Claude, by Anthropic).

Signed-off-by: Yassine Ouamer <yassine.ouamer@proton.me>
---
Changes in v2:
- Patch 3: also cut the size given back to the HID core, not only the
  one given to the programs: a program setting ctx->size to 0 kept the
  device's size, and the HID core read past device_data in
  hid_dump_report() and the driver's raw_event(). Reported by Sashiko
  in its review of v1.
- Patch 4: test a program setting ctx->size to 0 too, and fix the
  commit message: without patch 3, hidraw gets nothing, not the whole
  report.
- Link to v1: https://patch.msgid.link/20261202-hid-bpf-event-buffer-v1-0-53e3b6ce8336@proton.me

To: Jiri Kosina <jikos@kernel.org>
To: Benjamin Tissoires <bentiss@kernel.org>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: Shuah Khan <shuah@kernel.org>
Cc: linux-input@vger.kernel.org
Cc: bpf@vger.kernel.org
Cc: linux-kselftest@vger.kernel.org

---
Yassine Ouamer (4):
      HID: bpf: don't allocate an empty device event buffer
      selftests/hid: test a device event on a refused report descriptor
      HID: bpf: don't copy a report longer than the device event buffer
      selftests/hid: test a report longer than its descriptor declares

 drivers/hid/bpf/hid_bpf_dispatch.c      |  20 ++++-
 tools/testing/selftests/hid/hid_bpf.c   | 143 ++++++++++++++++++++++++++++++++
 tools/testing/selftests/hid/progs/hid.c |  75 +++++++++++++++++
 3 files changed, 237 insertions(+), 1 deletion(-)
---
base-commit: 47d0d5ce3cfca63a04eabcbeef7086d06240ff97
change-id: 20261202-hid-bpf-event-buffer-40948476084c

Best regards,
--  
Yassine Ouamer <yassine.ouamer@proton.me>


