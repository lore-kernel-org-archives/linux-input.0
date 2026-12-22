Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797968227;
	b=0INe+FmyUhwYM2v3sUmD1rnLFJOXTuCEOxLTPoKWJV4kVAFWjbMv2pYonK5hm/jNHbrV
	 cNI3qxUVCgje+V8hcS5ca0RBBdnAJgj/IjFtT8exmjynVeVPN1Bt0jUqHnsJB3/dUxHlJ
	 wkWSIzYaOPViOGKHnrCkm2i2kpy+AFmYgAzXNUdu4DsinYiVuyxxINqJx+P4U7qoc6sel
	 K+7e2akJ63KY/ARQDG/Hzd7ZWj1sI+lTqiF/Os1g//Je4LDaMpK+ZfN2mX9pFU8UJnDs9
	 OwJAvcb5THORroZu+5cc1x+jSWhWxzKICZxxUG0ktLoXU+w74o7M5faOhHv9ZOVhsXA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797968227;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=8xSiaAV7YbnVRj9OWiuikF7GQBeSg4Gfmi8f+pXAK4M=;
	b=VaMDv1jTKzk3mBgr7cu9H/jU0vj2qylmV1e6U56rIogA3u6EgZBgxRNF2gBiAwVREvo1
	 0fWq6AY0n+0oQluStt3KxJO816eRb0eVG5AYTAn8ZDl0J/fdTEQ8eElecd1xRpZSUvuvH
	 6zPV250x4DfPZanFrlVUkjY0jdmB+TbqwuJzYT7TrwdqRC5N3GxUPhTEV9U/4EHmk3eNl
	 durotFhDBMHiIj+dc7GmbqZV/xTi447p+wCg5TAG8I1WycnCJrveN/zJi3OnvjY9C/lQ6
	 gP0kUunja1cmHwEDLZZJZzija2vmNqrbI+4OowM99jG4rZDh1KrhmfyEJP76P48u/Hw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DV4fXhEX;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E067B606A337;
	Tue, 22 Dec 2026 19:37:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DV4fXhEX
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 05CA91F000E8;
	Tue, 22 Dec 2026 19:37:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797968226;
	bh=8xSiaAV7YbnVRj9OWiuikF7GQBeSg4Gfmi8f+pXAK4M=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=DV4fXhEXXaFgvN06CWnDiM3ZcuHslSXx7JymhNpaJF3+1/qhJRPRhkGI4jua9aRjL
	 eUlqaohi2fzC0a5seXNJZ0qXnzE9N+wDYUCIHizFpbGPtUtfreOu8oUPAhHro8NHWv
	 22HdC0GxNfDwS9OHaukTR+zET8VbeU05rlTcyFRP927C/UIAx4YBdcoLZyrsUOx/Zd
	 oCLGNJFKbarf05vXwXS4NuYRAGFF0V/KCsWpcTzrsSPKdTkRErb5EiC0+uu82fy5Nu
	 CgqVkoQHgLZoPhwtARwh+TUfvmtXcTnRr07pQDkGPr+nu5BcUl4dyrhL5pWYmzqRWF
	 5luADtiiVxuAA==
From: bentiss@kernel.org
Date: Tue, 22 Dec 2026 20:36:05 +0100
Subject: [PATCH 14/20] HID: bpf: don't copy a report longer than the device
 event buffer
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
Message-Id: <20261222-wip-hid-bpf-fixes-v1-14-dae7bfb60e48@kernel.org>
References: <20261222-wip-hid-bpf-fixes-v1-0-dae7bfb60e48@kernel.org>
In-Reply-To: <20261222-wip-hid-bpf-fixes-v1-0-dae7bfb60e48@kernel.org>
To: Jiri Kosina <jikos@kernel.org>, Alexei Starovoitov <ast@kernel.org>, 
 Shuah Khan <shuah@kernel.org>
Cc: Yifan Zhang <yfzhang23@stu.pku.edu.cn>, 
 Sechang Lim <rhkrqnwk98@gmail.com>, Xiang Mei <xmei5@asu.edu>, 
 Yassine Ouamer <yassine.ouamer@proton.me>, linux-kernel@vger.kernel.org, 
 linux-input@vger.kernel.org, bpf@vger.kernel.org, 
 linux-kselftest@vger.kernel.org, Benjamin Tissoires <bentiss@kernel.org>, 
 stable@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797968183; l=2844;
 i=bentiss@kernel.org; s=20230215; h=from:subject:message-id;
 bh=axQj/UN5Sa2/0bhOCMzG7TYFpJK32gigWj+rFgBvJmA=;
 b=evkfsr/6doDnLzd7YDZ+sT6RIWYceaP0YC5SGFe+hq9J8o0fT2gpa/s4hXK7nAqHlUcqC3cZa
 3ljp0SJHY/iDotd1q1b7vXMw40EDQ2UGdTGqtObEoRnbEf8vGoYNJA6
X-Developer-Key: i=bentiss@kernel.org; a=ed25519;
 pk=7D1DyAVh6ajCkuUTudt/chMuXWIJHlv2qCsRkIizvFw=

From: Yassine Ouamer <yassine.ouamer@proton.me>

dispatch_hid_bpf_device_event() copies each input report whole into
device_data, which is sized from the longest report the device's report
descriptor declares, rounded up to 64 bytes. Nothing makes a device
keep to its descriptor: through uhid (as bluetoothd does for Bluetooth
LE HID) or HIDP, a report is as long as the device sent it, and the HID
core accepts a longer report, ignoring the extra bytes. So once a
HID-BPF program with a hid_device_event hook is attached, a device can
write past device_data, with data of its choosing:

  BUG: KASAN: slab-out-of-bounds in dispatch_hid_bpf_device_event+0x1a9/0x3a0
  Write of size 128 at addr ffff888002baa500 by task hid_bpf/248
  Call Trace:
   __asan_memcpy
   dispatch_hid_bpf_device_event
   __hid_input_report
   hid_safe_input_report
   uhid_char_write

Copy only what fits and give the programs that size; the HID core and
hidraw then get the report cut the same way. Cut the size given back to
the HID core too, not only the programs' one: a program may set
ctx->size to 0, which keeps the size the report came with, and the HID
core would then read device_data up to the device's size, in
hid_dump_report() and the driver's raw_event(). The buffer still holds
the longest report the descriptor declares, so only bytes the descriptor
doesn't define are lost. Dropping such a report instead, as is done
when a program returns a size larger than the buffer, would lose every
report of a device that pads them as soon as a program is attached.

The bug was found while writing a HID-BPF program for that device; the
analysis, this change and its commit message were written with an AI
coding assistant (Claude, by Anthropic).

Fixes: 658ee5a64fcf ("HID: bpf: allocate data memory for device_event BPF programs")
Cc: stable@vger.kernel.org
Signed-off-by: Yassine Ouamer <yassine.ouamer@proton.me>
Signed-off-by: Benjamin Tissoires <bentiss@kernel.org>
---
 drivers/hid/bpf/hid_bpf_dispatch.c | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/drivers/hid/bpf/hid_bpf_dispatch.c b/drivers/hid/bpf/hid_bpf_dispatch.c
index 32f93b037410..e7cab116b57f 100644
--- a/drivers/hid/bpf/hid_bpf_dispatch.c
+++ b/drivers/hid/bpf/hid_bpf_dispatch.c
@@ -52,6 +52,15 @@ dispatch_hid_bpf_device_event(struct hid_device *hdev, enum hid_report_type type
 		return data;
 
 	allocated_data = READ_ONCE(hdev->bpf.allocated_data);
+
+	/*
+	 * A device may send a report longer than its report descriptor
+	 * declares, and so longer than the buffer: the programs get what
+	 * fits, which holds the longest report the descriptor declares.
+	 * Cut *size itself: a program leaving ctx->size at 0 keeps it.
+	 */
+	*size = min(*size, allocated_data);
+
 	ctx_kern = (struct hid_bpf_ctx_kern){
 		.ctx = {
 			.hid = hdev,

-- 
2.56.1

