Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796486825;
	b=H/TLgQzQDctBOFcZm8QPNWjC0fQoXGalTmXAgPjD5pfylaefiJiA8GaFJCN+piYCpW1G
	 Zov3QLWZ2YB1cwsCZyWF8eYSemxASxnUFFKm892C43//qDlwx08gMczI1wym5lOp6HXDo
	 X+2HhK65cCcYQCakFCkGHd/WmUyjOEXWD/ZKjZYB1YBbRclGfaxPQE59t0KVpaHa83GfS
	 GZQIinJJx0AKps84K6TVs01iPD0LPcwYtjSQjHpJD27GU/apd+wwbgA6mcs/fwfj03LiA
	 9PWtIlNLzU50uvXGxWNE0iE9vurgtPIFxsx6c30V3NEPiaD3zBtAlGNucxdFBsXLJbA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796486825;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=m2pbJ6ys5Z8Q6po0298QlPgDgiiyoIl1z7wcXkjvI58=;
	b=DP5+GBdm9ALtFwdpHMhsG1VAxskNnWyvOce5Eq6zng8hKoJS08jYHOYtc/V9ybbLM9NI
	 NkdxZoAzBQhTzEf61q/IiBdq2QMOMD8LakIP2/GaxEg5/IS0YwpF4isrB9Vzt66Wap5+3
	 IvmY1Q674i8iKkSB0vs32L7JWwpYprtV3E25xESw1veAYE253ja+pdmFyFTQ6n+h3aUVU
	 XNff1xsdJxziI2iIk56OQt3jVpxn9VK16dtNWZQdDJ+wD+jjHVlDMKirFURsqwHTCE9hz
	 gVsQm7zIlyN+YS48l4a0UP6t/VRVHDCBl0moZs1VavRWlN4pBliQ7VYPg4aj+c3fFjQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fYhnw36n;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A8023606A31F
	for <linux-input@vger.kernel.org>; Sat,  5 Dec 2026 16:07:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fYhnw36n
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796486825;
	b=mCKO9Y0XdXwiswVHMP1DwJHKWW9JGUGDkqBT65Sm1TXGRdDDr3csZ1xG9g2dgTIcy+Ob
	 Cquwqw3fHYvbc++I+hRLCE/T+0ie9m9vQOOiKaOEfyCPS8M3cLLmFbW1ruqv6RHEYGdzT
	 lb0AKildWhY/Ggc5eukKyejbgMviLQ3nvpzdJfV5701Jf3xyAvLrAXoP7W0FOQipxzv3V
	 WUjHwQ7MoM4aS9vpXgJGVobu8lrI/VpLKPViZkIQz04aouzLJw9Rhc5/5+W/WjoXVORJv
	 4j6EAXz5S/IMrMiob/PaaOGWXtMKm+8JyZioF5w9pw6+2RIlSnTeP2r2znHWpJ4/Vig==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796486825;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=m2pbJ6ys5Z8Q6po0298QlPgDgiiyoIl1z7wcXkjvI58=;
	b=Voi1kLl6Pds8+/+jEFz84rbPrpDdGU+1UrNGJYXRhJBon1wQ6dm7J+EPx06xbRRUNkYj
	 v2t3mC4KDQUhROM+3frsnmpsT7C9LZCEHGQ2Ow8p9xGWtZd1oRNvPYQaWlKbEdV+4P5Fy
	 7a6W0l06CrU8XE6firA/rrjv/ekfK9ik5erOnV1r5qTvgrEzp96qc+T4DlXvfIi0XXwC1
	 jzB8lRLH0Qa7V64fk0Kqk/qoVs4mo1iXFaeIN8moGiYkXhtJh/dJIb065dAHwjeniYxZ5
	 TMck38FMuMzoDX/NiQN+7mvexOjnlc1MP2CzDWJrVeg+yg2EYnBGjMRZErElrV1qTZg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id BFCF11F00936;
	Sat,  5 Dec 2026 16:07:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796486825;
	bh=m2pbJ6ys5Z8Q6po0298QlPgDgiiyoIl1z7wcXkjvI58=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=fYhnw36n7kvQlvk1iJfv/JpP3upWXzGQ7r/F5iO65Hbw4CdNw+eFTht8RkpRJoPUN
	 PEUQge234vB9KZUHgw49RSquyGh+WnJ5dMsWirXfkYhQYIMOit5aTZUsR0ReqdBBZu
	 m1nDi14LWbpF0qZ/vxd/O8Ev2MsdUtpHplweJxg1gvP0CAqYGwuaOQc6wiiGG2wNOc
	 3zPDoO6l1okEFado6SrbOfXzbmWLg2yTRF/xjBzk9HCr2jOSWcCCcoCbEns82nItVw
	 XnoD/LMNtIi+9LMqmWT6BxgEfQ2B5ZofhHMSL6Uk3GLz78xwxtxL/9JRua5mQ9nL9J
	 1M7Tu/rIpX/YQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 14365503A3;
	Sat,  5 Dec 2026 16:07:04 +0000 (UTC)
From: Maoyi Xie via B4 Relay <devnull+maoyixie.tju.gmail.com@kernel.org>
Subject: [PATCH v3 0/2] HID: intel-ish-hid: Size the buffers for a later,
 larger response
Date: Sun, 06 Dec 2026 00:07:02 +0800
Message-Id: <20261206-ishtp-hid-buffers-v3-0-1dff00637cb7@gmail.com>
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
X-B4-Tracking: v=1; b=H4sIAKc2FGsC/yWMSw7CMAwFr1J5jaU2QBS4CmKRj0PMIq3iFFWqe
 ncSWM7Tm9lBqDAJ3IcdCn1YeM4NzqcBfLL5RcihMahR6UmNV2RJdcHEAd0aIxVBo024XazTZCZ
 o3lIo8vZrPp5/ltW9ydce6g9nhdAVm33qU4/FuWCmrcJxfAEOQK+dlAAAAA==
X-Change-ID: 20261205-ishtp-hid-buffers-868d94ab6e81
To: Jiri Kosina <jikos@kernel.org>, 
 Srinivas Pandruvada <srinivas.pandruvada@linux.intel.com>
Cc: Maoyi Xie <maoyixie.tju@gmail.com>, linux-input@vger.kernel.org, 
 Benjamin Tissoires <bentiss@kernel.org>, Zhang Lixu <lixu.zhang@intel.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796486823; l=1437;
 i=maoyixie.tju@gmail.com; s=20261205; h=from:subject:message-id;
 bh=C8dVmQxPQCLlNr3nylp7hQvxhI8bl/w1HEta6vjYMc4=;
 b=iDB8icr87+HkxSKQUYPbwRUJbbOMe0nZgH6yVSGwGT2X0N0nS5krOUoTT1gamZ0lAk6O9pnCM
 w3HkipMXWCBDKQ1wTbiSadkh0Atr86IP7bazFQ4MsKkVnoG50z49Z8I
X-Developer-Key: i=maoyixie.tju@gmail.com; a=ed25519;
 pk=ydzJ0f1uQvj5L6EhJ06HNQgqdJc9AbK3VpVFt+TW8R8=
X-Endpoint-Received: by B4 Relay for maoyixie.tju@gmail.com/20261205 with
 auth_id=1755
X-Original-From: Maoyi Xie <maoyixie.tju@gmail.com>
Reply-To: maoyixie.tju@gmail.com

Both patches fix buffers in process_recv() that are allocated for the
first firmware response and then reused for later, larger ones.

Patch 2 now allocates MAX_HID_DEVICES entries. A count above
MAX_HID_DEVICES is left to the pending patch [1].

The series is now based on hid.git for-next. On for-7.4/upstream-fixes,
patch 2 conflicts with the older devm_kcalloc() call. I can send a
version for that branch if you prefer.

I used an LLM to help write the harness and these patches.

Changes in v3:
- Patch 1 is unchanged except for the tags from Zhang Lixu and
  Srinivas Pandruvada.
- Patch 2 uses MAX_HID_DEVICES instead of U8_MAX, as Zhang Lixu
  suggested.

v2: https://lore.kernel.org/linux-input/20261125090633.1385386-1-maoyixie.tju@gmail.com/
v1: https://lore.kernel.org/linux-input/20261123092816.2200718-1-maoyixie.tju@gmail.com/

[1] https://lore.kernel.org/all/tencent_130404E5ABECE66E8D0E70D8E6892C751C0A@qq.com/

---
Maoyi Xie (2):
      HID: intel-ish-hid: Reallocate the descriptor buffers for a longer response
      HID: intel-ish-hid: Allocate hid_devices for MAX_HID_DEVICES entries

 drivers/hid/intel-ish-hid/ishtp-hid-client.c | 27 ++++++++++++++++-----------
 1 file changed, 16 insertions(+), 11 deletions(-)
---
base-commit: 47d0d5ce3cfca63a04eabcbeef7086d06240ff97
change-id: 20261205-ishtp-hid-buffers-868d94ab6e81

Best regards,
-- 
Maoyi Xie <maoyixie.tju@gmail.com>


