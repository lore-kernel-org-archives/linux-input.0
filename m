Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798098938;
	b=Y36GgjTqEyyG6ZP76i2qOLe6shJVIXRiUBxk7I+spqnfby9dCyN5sNueGuOo3PLpmSPw
	 c9LAAbXgZUuqWYmj8McwqY6dsjqi4qBHYY3sb+KZboteU6RfTXYZC8o1XIoHVxy4Y1j+a
	 cEE4951+xcFfO8sWKIhpj2U7OOuOBbucAqJDeFs1SVWrSIKpfzrxTPyV++XMyZ30EY2Kw
	 XDQY4YIUK4Cd9desTd6v5sQLFd3dQp11HsZHEkTCK8OONuObZu0sMBXMCgoVgwV6FFJSq
	 8sx9yAgxYUepRHKR/2P+GhUWd4xkq4mObAHleRPRJHiH4zzMyGwt2FE45aH5T73RO9A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798098938;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=3Ahuj/TPH9vomY1ER7Q7RnB1O71IsqHKdM6CE7Ex6ZE=;
	b=P4aGmqjIo9KXbMnk9J7WQ8/LGbA9u0ZOJXvuYXS5F1kpSHypfeXhGcA9B3YRav/tCYtR
	 fzyic8rPiT9nwhBd09i87QhCY+WvlIlZakoYb88PWdfH9YqpjtF82h9kajLTJl5P6xt4y
	 pJjI/oQY55GPwLXewJoRBQTttXTrC5oZeJJZkrUbwS15T/KoAOITkdODPHyZ6wqh7b4ra
	 sXOZQORHZTnIRwGhZhi8ZlFwIHti9pIcVi4xvRU9lVjd3tsb0OGWX8usR07v9jDMSP4LW
	 z9xArbgsc331e3tOZ6brWO9Q7clsNjWO1Dz7serJ/F3+niE0bDk5z5+gGkwiNF49N4g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dO1aqpBg;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 02287606A333;
	Thu, 24 Dec 2026 07:55:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dO1aqpBg
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798098937;
	b=jxi3b7tchs12hM3fMzwQwrQqAPSvT9zj017SD1XnOfFYalYREJF/CORNPvVUYUhCLNG2
	 QLnXSbSAgmXM+XpHxY15nTDT2CeOkugXVYTPlgmJRLUHdLmYAUAlGU43sCqwaVKmUeOqw
	 CQDR45k+10SOkXnpzv9yGB0JexL63dGxwRBuIgx7FHYnrHR3HP+JW2EtpI8teijr42FG3
	 KjoLn7Zb/gvmhdf6RocUspNXp9NbHbSqaUkz+N/55mCSItpcUpAfbhTJIoccgIgQP6oxR
	 Vle9T+iUukQEAqHt50+EpabXhUYJVLwOc7dVIh1KyG9IdWrN/WZbJP1IvEH3H1LV0Ig==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798098937;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=3Ahuj/TPH9vomY1ER7Q7RnB1O71IsqHKdM6CE7Ex6ZE=;
	b=Cbr25O/FqalV9SfPiQIv2fWw9CSSRpeH4gY2jCBenp6wwgnWVKl90ByQwwXmKRgWvSWd
	 oXIW7BCGb/IKeEieMkna/797wf7dxkeGUPtWPKJihbcUO7OMr6te2fSNU2Rb+F4Zf2isV
	 TAwwv9PgCj9MMg0cub0IGqv92bj33wuCYf4ZFXzGjn8ScH2QQyuDhkqlnFr7VjHGJjYe4
	 lOhwzHtIvRmQjZdgxLs1KPbSTPxKKi5yDSDe6HL1N8MZQg/yUpvz9JT5IRiuTK8C23/7N
	 nXc7m5/R9uOxi7N+YJdPy/vIfh1AmNzSyRXATApBTWNIbFenEZgO2N9F0a+HeVY2f6A==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 375B81F000DB;
	Thu, 24 Dec 2026 07:55:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798098937;
	bh=3Ahuj/TPH9vomY1ER7Q7RnB1O71IsqHKdM6CE7Ex6ZE=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=dO1aqpBggSD73eXdLKIANquK+X7jhA/08deYeTlJnmTXuceW1rNh/VjlLGrGgoRlF
	 RubKbjxn0crdCXM5OGYFNriWGdy+nlItCOLNze936hVe6BYoMcCUKkQe1waBiTiWnK
	 BByoSTw48rO6CS+ys+v6lUzDRURY1OvOsvusYM4ownfj6ndYxDqnzu5pG/oQDlgq6v
	 vBWBxPyyN0Q7h4WkuSBpKg9U6A9/C/1URRlNK0SyVbcCh5i4ZRBX3TOFHvDt/N+zsV
	 x9AMK4qosCfpjwbiDcWUEvp34LSF/7QlbHHpIHcvdVcGw97dvbbLmpCxCHrIHZ9vUL
	 PPbZ+IBI6ukmw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id B647D573FB;
	Thu, 24 Dec 2026 07:55:36 +0000 (UTC)
From: Peter Favrholdt via B4 Relay <devnull+linux.how.dk@kernel.org>
Subject: [PATCH 0/2] HID: recognize Win8 PTPHQA certification blob on
 Digitizers page
Date: Thu, 24 Dec 2026 08:55:35 +0100
Message-Id: <20261224-hid-win8-ptphqa-digitizer-page-v1-0-7b188e5f0fb5@how.dk>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXNwQrCMBCE4Vcpe3YhWbGIryIe0mTbjIcYk1bF0
 nc36vGD4Z+VqhZopVO3UtEHKm6pwe468tGlSRmhmcRIb0X2HBH4iXTkPOd4dxwwYcZbC2fX1mJ
 c8IMcrOlHapFcdMTrd3C+/F2X4ap+/lZp2z5I8q82ggAAAA==
X-Change-ID: 20261223-hid-win8-ptphqa-digitizer-page-20adcb25106f
To: Jiri Kosina <jikos@kernel.org>, Benjamin Tissoires <bentiss@kernel.org>, 
 Henrik Rydberg <rydberg@bitmath.org>, Shuah Khan <shuah@kernel.org>
Cc: linux-input@vger.kernel.org, linux-kselftest@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Peter Favrholdt <linux@how.dk>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798098936; l=2155;
 i=linux@how.dk; s=20261224; h=from:subject:message-id;
 bh=ezyQ3qckMj+Pc5CKoYJdBX2SWlC7jIJJsV0M66SbhxM=;
 b=bvPvfoza5jBOnLhODlyexGAgsukzyq6jLDXAjavpUYceuxWXKrBMS8L61oIsdja0jf1eP8sFs
 ZT1ACdlEW5NBL0rTLWBvBvUed2cgndcNxsdX/lY4QFwprbgWf9v6IOV
X-Developer-Key: i=linux@how.dk; a=ed25519;
 pk=cbkfs6tFdODedO7bUx/BY9J8nSjRKU9ajNzIcwblsC8=
X-Endpoint-Received: by B4 Relay for linux@how.dk/20261224 with
 auth_id=1987
X-Original-From: Peter Favrholdt <linux@how.dk>
Reply-To: linux@how.dk

Some Windows Precision Touchpads, specifically the Elan/Wacom WACF2205
(04F3:3355) ForcePad used in Lenovo Yoga Pro Gen 11 laptops (Yoga Pro 9
15N1X11 and Yoga Pro 7a 15ASH11), declare their 256-byte Win8 PTPHQA
certification blob feature report (Report ID 0x06, usage 0xc5, 8-bit x
256) with Usage Page 0x000d (Digitizers) still active instead of vendor
page 0xff00.

Because hid_scan_feature_usage() only checks 0xff0000c5, these devices
fall back to HID_GROUP_MULTITOUCH / MT_CLS_DEFAULT instead of
HID_GROUP_MULTITOUCH_WIN_8 / MT_CLS_WIN_8, breaking hardware palm
rejection (ABS_MT_TOOL_TYPE), forcing HID_QUIRK_MULTI_INPUT, and
dropping the integrated stylus collection (Yoga Pen Gen 2 on Report ID
0x12).

Patch 1 recognizes 0x000d00c5 alongside 0xff0000c5 in hid-core and
hid-multitouch. Patch 2 adds a corresponding hid selftest covering
group classification, Win8 confidence/palm rejection, and stylus
export.

Tested on Lenovo Yoga Pro 9 15N1X11 (WACF2205:00 04F3:3355):
- Device now classifies as HID_GROUP_MULTITOUCH_WIN_8 (g0004) without
  a spurious duplicate Touchpad input node.
- Finger touch, hardware palm rejection (ABS_MT_TOOL_TYPE), and pen
  input verified on hardware.
- Kernel HID selftests (test_hid_core.py, test_multitouch.py,
  test_tablet.py): 1422 passed, 1281 skipped, 0 failed (including the
  new TestElan_04f3_3355, which failed on g0002 before Patch 1).
- Compile-tested with W=1 against hid/for-next with 0 warnings.

Signed-off-by: Peter Favrholdt <linux@how.dk>
---
Peter Favrholdt (2):
      HID: recognize Win8 PTPHQA certification blob on Digitizers usage page
      selftests: hid: add test for Win8 PTP with 0x000d00c5 certification blob

 drivers/hid/hid-core.c                             |  9 +++++-
 drivers/hid/hid-multitouch.c                       |  1 +
 .../testing/selftests/hid/tests/test_multitouch.py | 33 ++++++++++++++++++++++
 3 files changed, 42 insertions(+), 1 deletion(-)
---
base-commit: 2bab49aaaa1c97aa7bb5a8ba8cbf80d2019981f1
change-id: 20261223-hid-win8-ptphqa-digitizer-page-20adcb25106f

Best regards,
--  
Peter Favrholdt <linux@how.dk>


