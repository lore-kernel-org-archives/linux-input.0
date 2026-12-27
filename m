Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798388988;
	b=wmnTrW/qQg1UUVPNjDjcVFm4IA+EBZBhUFhjUeWJMdy8Kbu/O7OCksz50UsHVcwS/55p
	 TCzw4MJhSSloD+odvrLWtNLLVRya16yWqqMdJFzFIikE3eKa8lJS+MskNCbGGQVo/pp2T
	 BVHDRFLlonco34y49+vlA/YMijXD7EycS9mujOsRJBR0hndC/fvmii6Or0XNjguqWnkS+
	 XTBhjJIFqYsR68XsKj3a+NT7V2jVm1DBYFR0lqxd+4rSsK3gNBZ0d1+/pyB0Iv1GozzJO
	 vt28J+vL6Z0PhXKTNznlbfQGqut94kWTfqRCwZOhqwW+n01CJtBKlUjxIxBrmJtVw5g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798388988;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=hi+CD05eQou6BQANr1hBN7tEyeByyYuTDC1EbAbrJ4g=;
	b=B7B1AjwR2to8VwgLy7oXFyz/UCtSxnsZU02NPf7aOB+ZHrwS+5fgRtLorKnhnLcqc9sd
	 jggURV3tcXNMattjgbbBajzYLKisiy/iO+OOl8Wv00DqwRyAxRMHcxjWr4SFgFsbHzNwA
	 FpbaxYAMsyQ/ip4b/StyX5EBPcBSiswincvbV3hkqygixPwVnVuMPC4Hu+neM3dN4MN0a
	 8HO1+GnqD2WmmzlCWWGYuy30ZgrR5Pj4fXtd/sZHscqtc3V0UpVC3puqZx1fyhmHtnFAf
	 F4+YnmolSkQ4iSy9r747bG6vrKlVIa220wskvyArXYZ3Fqk4JEmMS7f06i5fpLg9IhA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QBojAk07;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9868F606A31A;
	Sun, 27 Dec 2026 16:29:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QBojAk07
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798388988;
	b=MzX3mSTlb45T2nyf/4noL1r+8K38+HF049/HqtT4S0vqnHpXbMrPakqSK0ywb6IdoDHh
	 DJ+GEua9Fs8YKgwGVVhHdv/VBgZCo2NbTeWx0w/XZKAK2cOl/JL8v7tLmsRKLuGAyd8xc
	 vG0c8OVf5D2eTA8KTVhkueDQXwGvrZTQUpFEM6MsL6D02z1DDh/5Y6hrJZ/xsNvddi8Sr
	 qDCSDoU1cYEG8XCZtOn3bA/agf5cLlGUOUQ2hToMf8A/QWX9/xfmxJT4fDCGVfsJdjaZb
	 by57Q9LB/H8YtJxJx+5jfFzTtzd8ZHGbNQR5AINgbVE6GbgZZYdJWR49xrAfbUCIMQA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798388988;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=hi+CD05eQou6BQANr1hBN7tEyeByyYuTDC1EbAbrJ4g=;
	b=1wphLN7oEzaNNS0qGaNwepkpJBWVUhgRJ2gxRw2XeXB+RYIe8809y17Qv/o6I0LPaCgu
	 IgjVemkYsHd9P22ZDaRrSb59GHTq7Am40IAdDLsJP8CIEkR+JjzQenIvAPhe/ABfCD8Eb
	 zOQrx2GyWZgS9kAwAUndUL0Fw/vqjaoiPWcz2mok4RFWlfX5saNszPRRx+nppp+qPz8pj
	 uB7hy8dzfEZRI6a3QXZvXfkkHmhLPqv9/O/55ny0lrLrEFPbsaIY/b1tkG/RgMrUHb9qh
	 7lEQMDguQFBFOhO3ETlPUUU+XJixwRBAwwOVEn80wLERPUDv7u5lDteV6gIug+Phxqg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id C1A471F000DA;
	Sun, 27 Dec 2026 16:29:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798388988;
	bh=hi+CD05eQou6BQANr1hBN7tEyeByyYuTDC1EbAbrJ4g=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=QBojAk07cJxbFbDtqEBc1VmyVoD7BWNOeRNmXdUKzwqEbE9+Zsn2gf+t3XiXCw5Fo
	 HZvYu9vNW0dSAjY6VLA6f7LHRTNz2P5D2LklRbJR9/cBtd2eSfk0+DCKS6tIkxi5y2
	 /wIbbsfDnRpfvviypMb3ew6CIqdPqYn2FOOeTurXysCVQ5JimaGICtsOpAO5/1jqQB
	 Yp0tq4FtMnzP6dskR0eGWdwrjOi/WEPU18asWtlOwJg2NCkWO7ydsclESZyKqkbWbe
	 IeSrMEf5SAYL4tKEJNPNzkcK9D1hP3sCS7fw52xpF/KaWBv5A9REw0iNJNYi0TYJzL
	 9Q/H0OQ84d+Jg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 26B6F58153;
	Sun, 27 Dec 2026 16:29:47 +0000 (UTC)
From: =?utf-8?q?=C4=B0lkecan_Bozdo=C4=9Fan_via_B4_Relay?= <devnull+ilkecan.protonmail.com@kernel.org>
Subject: [PATCH 0/2] HID: input: stop making keyboards look like joysticks
Date: Sun, 27 Dec 2026 19:28:35 +0300
Message-Id: <20261227-hid-system-control-dpad-v1-0-018ad89630cc@protonmail.com>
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
Content-Transfer-Encoding: 8bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMwQrCMAyA4VcZORvogkzwVcRD16Quou1oOlHG3
 n1Vj9/h/1cwKSoG526FIi81zamhP3QQJp9ugsrNQI6GnuiEkzLax6o8MeRUS34gz56Ro4/s2R3
 dSNDquUjU9+98uf5ty3iXUL872LYdLRwDXnsAAAA=
X-Change-ID: 20261227-hid-system-control-dpad-dfafdad040b2
To: Jiri Kosina <jikos@kernel.org>, Benjamin Tissoires <bentiss@kernel.org>, 
 Aseda Aboagye <aaboagye@chromium.org>, Carlos Llamas <cmllamas@google.com>, 
 Terry Tritton <terry.tritton@linaro.org>, Shuah Khan <shuah@kernel.org>
Cc: linux-input@vger.kernel.org, linux-kselftest@vger.kernel.org, 
 =?utf-8?q?=C4=B0lkecan_Bozdo=C4=9Fan?= <ilkecan@protonmail.com>, 
 stable@vger.kernel.org
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=1471;
 i=ilkecan@protonmail.com; h=from:subject:message-id;
 bh=FzrmjoT9rIb+oJkmoEbec6IeZpUU5prOxoSkkQCEDqM=;
 b=owJ4nJvAy8zAJdZ1b9rU1REyxxhPqyUxZBva/PRVzve553n+yxPHtZxyOhkbV79SYlyQ92nT3
 2c3WF+m18R0lLIwiHExyIopsizMqC6QMZw9s1d+OivMHFYmkCEMXJwCMJHOGQx/uHcphP2f3y81
 e9sm4Uk3mkpO7Vgw2a3y1U6eBvlipWclTxh+MfGtCbFWSNY61xNw8dD81QGn7/razYl2mlyi9vx
 +1yF/FgAFBkyV
X-Developer-Key: i=ilkecan@protonmail.com; a=openpgp;
 fpr=76CC66062AEBDD5C34CB1797FA2693580F3C44C5
X-Endpoint-Received: by B4 Relay for ilkecan@protonmail.com/default with
 auth_id=2008
X-Original-From: =?utf-8?q?=C4=B0lkecan_Bozdo=C4=9Fan?= <ilkecan@protonmail.com>
Reply-To: ilkecan@protonmail.com

Since v6.14, keyboards whose System Control usage range includes the
D-pad get hat axes, so games can mistake them for joysticks. Stable
kernels such as v6.6.76 and v6.12.13 are affected too. Patch 1 fixes
this and patch 2 adds a test.

systemd recently added a hwdb entry that hides the problem for USB
keyboards [1]. The kernel fix also covers systems without that entry.

I ran the HID keyboard, gamepad, mouse and core selftests on v7.4 in
QEMU. The new test fails without patch 1 and passes with it. The other
results do not change.

I also replayed the full report descriptor of my Keychron Q6 Max's
System Control interface through uhid. With patch 1, the System Control
device loses the hat axes and udev no longer tags it as a joystick. I
have not run the patched kernel with the physical keyboard.

[1] https://github.com/systemd/systemd/pull/45637

Signed-off-by: İlkecan Bozdoğan <ilkecan@protonmail.com>
---
İlkecan Bozdoğan (2):
      HID: input: ignore D-pad usages in System Control collections
      selftests/hid: test the D-pad in System Control collections

 drivers/hid/hid-input.c                            |  3 ++
 tools/testing/selftests/hid/tests/test_keyboard.py | 40 ++++++++++++++++++++++
 2 files changed, 43 insertions(+)
---
base-commit: 87b69755cfd30f028f8f8822a7f1ea88036f7d88
change-id: 20261227-hid-system-control-dpad-dfafdad040b2

Best regards,
--  
İlkecan Bozdoğan <ilkecan@protonmail.com>


