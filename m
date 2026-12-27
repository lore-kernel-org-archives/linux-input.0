Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798388988;
	b=cKzeVoQxHROXR7MDJJ/npumbHvcnmHAVhlyEQ0lha8tD1aRwE/BbJPVnoYGOQ+wNlJJg
	 knDY42o2/VBm1KQSg/1L+JYNPGNlJm0sb23rrF/RSVd7w42E94GX7ot1A3x9eLIoV57Xr
	 P1o4wHrdjoV0jK+2rJKMgGbHztLJnD6pA/dK0w2D32kc/W7tkGVYltv5U6ColIu/qQQpF
	 siYMH2ImdhiJAbZE1WEsc0Od9dPXSwZUkX0yD2/PbQ85Jt/Jl4mINiwGcp714uwZgsNGN
	 yNi43GpHIL2HhhGE0w3lt93yDpk77QaKhNSxP8wum6b5C+4j9HCRin6HjMvhhnKamHg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798388988;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=2BumN5ZmnXv4K/mJJgWHENrxqdIVnZDoAq36xq9yF1A=;
	b=AKwthbFmNpjOpzQUoPyNy6NWkEBfE90TRIZ09wJhIDQ1b9k83Hs7VlCb1T1OMkD/2DyA
	 avfQM0yoez0wSZe+CKlf/uesFbsDDsROMNrzw6SfjyMswQrLwB3rw/mzDao3cJhX+jkSV
	 oAHFvdGUlr29twAWbPCVEvlZ7jKda+rw06w+S4rBYtxTWNtOxey2hhVMSrVOW7+FEZuV4
	 mWp1A76c4z9xYUt1AMbEuFT1JdrO8QQXI9sZm+YFbRsYUd2iXrFFS/CU2KxVPn8ElBlqy
	 cl5Ien1fQL+F7ES87qRI8gsh97gT61QdZqhXT6ynvGa/qeoA7mce8xsbBQXrOqeJMYQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=m1MF4jus;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D6117606A322;
	Sun, 27 Dec 2026 16:29:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=m1MF4jus
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798388988;
	b=1SUs1EFCzVgul1SunARAatC0Pr8grYuVE1dT8V5F2I0h4pXRcUT9gyVyHENSe6t3pbTr
	 EKcNH6VyrP1bx3VWncPJYPJoTz4Iy+7O7GY5yaKprVu19fBoeGlri7WKl6odKkicaGS5O
	 aOy3G9dtr5kSwzG5Tdo01w2eDD/IJhVP/1u7rB8wEj6O02jYmKOYv4ytW+zrmtZBaJzxT
	 ms8X2i0Ku2Q1g4UZSvo80hB6rDxhhbONaH2fghd+YHRwSf4Ukz/Vo4jKKgE+m2VBnk4G4
	 DsZ4t6oB57otf4clWYfr/WjHfbCz4/Mw5fKAqMST1Qo+04qoViC106uGG/irilqHtaA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798388988;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=2BumN5ZmnXv4K/mJJgWHENrxqdIVnZDoAq36xq9yF1A=;
	b=ZpcSB038vAFsQF+s5B+ZukRBrrsC97UL+3psnX38bUYVrc/Jsc75qOQUHs9wZ6AltLd6
	 4JN9iWazxPyxAZQfFRAmNOGU6vpOtafHEXIxiFabwZIN07ZXs8Z66UgZyWBzy7STzdwOo
	 x3IaVy3X5C/NKQWzR0cOEASM8ukyGZwy+pDX6+lQkZ7P1TYNjiCmFC5FlTYzMOq/LQHnp
	 Anryc52DFg/k1woTKWUVXTNkVThTnYAtXASbNSrm21Ey4owNv9IpdLigXwCcVFfbBYw9S
	 XfZ7qIiRAOFl7ZJoJRGD2f2iU/iq0f9i28dBr8UIyytKpH1fu0Ql/YZycl7CuiQ+kdQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 278D11F000D9;
	Sun, 27 Dec 2026 16:29:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798388988;
	bh=2BumN5ZmnXv4K/mJJgWHENrxqdIVnZDoAq36xq9yF1A=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=m1MF4jus25CjoeMgqsr2Aup6Eozm7GYoKHOS+gP9/8UCOKVTCXSkv+8/4c+W/hBBD
	 7HYmaGOTE6IrqQAybG1WYiVyZgP9sSDEVNjrXlgHTH6jGlBObOquBzUn46i3ENUQsv
	 9PoDrlJpBOaSv3hqhnOqmW/WLAf9WtWs6j1uqg/IjR6sdihfHEvJqrEK1sV+lXE82n
	 A7dX+sNZ4vqWE9gNVJhCYygdM/uu+sXKGpP22cV9i0zQ6b35IuvINnJoyntmmneF6f
	 cSYlDGiKz8iA/7Ll+Ixo4bOASJUDVLcp5bo2TVQh/9Aki/fP/w3yWv9Z9WrBUGoQdx
	 DOxHgiQYeINZQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id AB6ED58157;
	Sun, 27 Dec 2026 16:29:47 +0000 (UTC)
From: =?utf-8?q?=C4=B0lkecan_Bozdo=C4=9Fan_via_B4_Relay?= <devnull+ilkecan.protonmail.com@kernel.org>
Date: Sun, 27 Dec 2026 19:28:37 +0300
Subject: [PATCH 2/2] selftests/hid: test the D-pad in System Control
 collections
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
Message-Id: <20261227-hid-system-control-dpad-v1-2-018ad89630cc@protonmail.com>
References: <20261227-hid-system-control-dpad-v1-0-018ad89630cc@protonmail.com>
In-Reply-To: <20261227-hid-system-control-dpad-v1-0-018ad89630cc@protonmail.com>
To: Jiri Kosina <jikos@kernel.org>, Benjamin Tissoires <bentiss@kernel.org>, 
 Aseda Aboagye <aaboagye@chromium.org>, Carlos Llamas <cmllamas@google.com>, 
 Terry Tritton <terry.tritton@linaro.org>, Shuah Khan <shuah@kernel.org>
Cc: linux-input@vger.kernel.org, linux-kselftest@vger.kernel.org, 
 =?utf-8?q?=C4=B0lkecan_Bozdo=C4=9Fan?= <ilkecan@protonmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=2702;
 i=ilkecan@protonmail.com; h=from:subject:message-id;
 bh=T5y0lBT9BJg4I4LfJC9tMVqeBy55yNCY3hTxcTGAsGc=;
 b=owJ4nJvAy8zAJdZ1b9rU1REyxxhPqyUxZBva/GT+ccTiftw6obbLFax+J49X7gqbfTCh0LlKu
 //rJGmrC/M6SlkYxLgYZMUUWRZmVBfIGM6e2Ss/nRVmDisTyBAGLk4BmEjHOYZ/Fo7OnEFZXaaF
 m6ZHGKTJCf048WrXlOZjU/ziejLV57deYfifcT/h5/wNpzi9uNK2u+69tmJbQ9rD+tUXtm4usdU
 z2f+eBQCrxkz1
X-Developer-Key: i=ilkecan@protonmail.com; a=openpgp;
 fpr=76CC66062AEBDD5C34CB1797FA2693580F3C44C5
X-Endpoint-Received: by B4 Relay for ilkecan@protonmail.com/default with
 auth_id=2008
X-Original-From: =?utf-8?q?=C4=B0lkecan_Bozdo=C4=9Fan?= <ilkecan@protonmail.com>
Reply-To: ilkecan@protonmail.com
Content-Transfer-Encoding: 8bit

From: İlkecan Bozdoğan <ilkecan@protonmail.com>

Add the System Control collection of a Keychron Q6 Max, whose usage
range includes the D-pad. Check that the kernel creates no hat axes for
it, since they make userspace take the keyboard for a joystick.

Also check that the power and "Do Not Disturb" keys are still mapped.

Signed-off-by: İlkecan Bozdoğan <ilkecan@protonmail.com>
---
 tools/testing/selftests/hid/tests/test_keyboard.py | 40 ++++++++++++++++++++++
 1 file changed, 40 insertions(+)

diff --git a/tools/testing/selftests/hid/tests/test_keyboard.py b/tools/testing/selftests/hid/tests/test_keyboard.py
index b3b2bdbf63b7..c7e6067b053d 100644
--- a/tools/testing/selftests/hid/tests/test_keyboard.py
+++ b/tools/testing/selftests/hid/tests/test_keyboard.py
@@ -483,3 +483,43 @@ class TestLEDKeyboard(BaseTest.TestKeyboard):
 class TestPrimaxKeyboard(BaseTest.TestKeyboard):
     def create_device(self):
         return PrimaxKeyboard()
+
+
+class TestSystemControlRange(base.BaseTestCase.TestUhid):
+    """
+    Some keyboards declare a range of System Control usages that includes the
+    D-pad. The D-pad must be ignored there, or userspace takes the keyboard for
+    a joystick.
+    """
+
+    def create_device(self):
+        # fmt: off
+        # Taken from a Keychron Q6 Max
+        report_descriptor = [
+            0x05, 0x01,                    # Usage Page (Generic Desktop)
+            0x09, 0x80,                    # Usage (System Control)
+            0xA1, 0x01,                    # Collection (Application)
+            0x85, 0x03,                    # .Report ID (3)
+            0x19, 0x01,                    # .Usage Minimum (1)
+            0x2A, 0xB7, 0x00,              # .Usage Maximum (183)
+            0x15, 0x01,                    # .Logical Minimum (1)
+            0x26, 0xB7, 0x00,              # .Logical Maximum (183)
+            0x95, 0x01,                    # .Report Count (1)
+            0x75, 0x10,                    # .Report Size (16)
+            0x81, 0x00,                    # .Input (Data,Arr,Abs)
+            0xC0,                          # End Collection
+        ]
+        # fmt: on
+        return base.UHIDTestDevice(
+            name=None, rdesc=report_descriptor, application="System Control"
+        )
+
+    def test_dpad_is_ignored(self):
+        evdev = self.uhdev.get_evdev()
+
+        assert not evdev.has(libevdev.EV_ABS.ABS_HAT0X)
+        assert not evdev.has(libevdev.EV_ABS.ABS_HAT0Y)
+
+        assert evdev.has(libevdev.EV_KEY.KEY_POWER)
+        # libevdev before 1.13.3 does not know the name KEY_DO_NOT_DISTURB
+        assert evdev.has(libevdev.evbit("EV_KEY", 0x24F))

-- 
2.56.1


