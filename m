Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796486826;
	b=5qh3YcOO4NClKtAL7UowVTlnsnslI0mdxoHevZ3tZM+ZQlOVBpNzuB3e9A7x54U20vqO
	 tK7PXwEa9le7KqoGTNbXUunpA1Zzmzfqw3hszaGppU7fO9xsnhysiIqa74NUqTFFFQGW7
	 JsDThJGClPVwl7+/xdvqBmysL/DdXhagQDMSUUhZoJuUV2zO7CYfN4AWgfevumQAk+rEo
	 jL0Zxi8Bnu9ucDyh5m5+lFTyi0i9DYscyjG+gPH7C0uYRfWqXOd0qEvic5hjGB+Nn+/HN
	 z1rdvJSRBrY0fbCqSCkoaEKdhMzFQ7JvhGKKWZ7VYgdhMwzYwll5OE7XVAfT2LLHFig==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796486826;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=1bNTCAt2iXoOMs1mdL05zJm53htz7kohs7JxIs+2kp8=;
	b=ny3iMa8JwxsOdig5YpEMoAV7gTk1IIK3Y8nYlJ+FvldinaaPaM5+O2jWxmO2LnN140ff
	 ZZpjCIzz/5IkivG166KPSO/xih2QIOMpxcILU0VHUlkTDnSBpBajniMkiAhLKiyAbYAgc
	 bJOmiqt0IFDRfcVlmFDGDER6iqOGpqxfO85ZECvMWltcXW5ujVLOrcxu9ym4wi/FEF1J6
	 QzzNzD97USVMzUM1u9M/vcHZqaAC1ERK65v7cymqK9FFTlNiz0rocftqxhCPldCy9yLcF
	 DhhgLAgqYaVXUSaQLHwk1YxkPKiyaSXjTta6HFfJqr3NF/9SxcVxWuutAnbfDpb9LzQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=J+lT6fBw;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 26934606A334
	for <linux-input@vger.kernel.org>; Sat,  5 Dec 2026 16:07:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=J+lT6fBw
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796486825;
	b=Cd4kAQrCavIkwRpYYRRf6hmHbycebunhLhWAA/XGN3EaJMPNYn+ZWJRbOC2TQRzpkMUD
	 WSEcyQii+wnZLWq7qn+w0f2/sbqweyPbDH7EFteVvGjwzeIGCf4jYqlK1oXfY/x07VyCT
	 1K321RNg14O+I/uulor0W7jIg1HdgcWUSiNX5Wy0ye0Tt9CU/E3eifE6fHXuru7PlIkFR
	 16aPXObUg2VfTJGQIrJ41pHkFzE8whhVwq56VqiW0FEr6vhYB609drITJVg2kLnSjiRcS
	 VW22h1RvHRzuqFa0SQlKdzNmiZu7ch3JZehpw1mykwgta7uxwsH226K1SIs8QO6kXYg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796486825;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=1bNTCAt2iXoOMs1mdL05zJm53htz7kohs7JxIs+2kp8=;
	b=fyW4/Y3Ho4WrGTAc/TIITsZsEjJg1LChTgoN/0gNALq9Gc29wlVun3q/ZamBYqeY+tRX
	 Oe88qlYEL97O6CifQHegkAzxJSAWFI3+JxiDrkX8V+tV5WJ4jG6XmRMt/BjQA4Z18TC63
	 fKF9NbMWxFbtYYIlggrBBYOzcozWnZKfJVHoPHX03TeFArv1Pq1nRDNysOYEr6/OSW9V1
	 SXMqxXlHLyg8u1jgc7/fAurgwipGNrkbzcNP0TJs73L242CjkhOGSX70z5jM7XANUSNXA
	 xVZOzMba+7AINtEZffVeECLx+wSZpxR2YXRV339K1AdICl7bQA4fXgHbbXtW/0DOMyQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 0D67C1F00A10;
	Sat,  5 Dec 2026 16:07:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796486825;
	bh=1bNTCAt2iXoOMs1mdL05zJm53htz7kohs7JxIs+2kp8=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=J+lT6fBw7RRFZf3XKJq512M0sgzlFiv4kAlESPL70dZUmtAhHSkcRVtjG5DKJaGGw
	 S1cdWnQo9X6b9Vtes3LPoC5aVKkEstOvfSVvdezu0tHuygr7YhKH+NVWAjhOYWsNDB
	 xHXEN9Mc81k00sUmbl9RQQo+0YWA3seOf9mX0fIQ2W4/jZ7QJnsi0Io1tFaWeZ0ryI
	 zA2hR0Cu2j5H1BG85D2e/lhi4bS+aBiFUz774eQdZ/wv8VmKf2G2t+GN8jbF6Hx508
	 eEdTk6+payDT1FGlNWYiPCEvBzcRux7ET2qylhMvvu5WPpIFTylfFfsP3RNVmxwMTa
	 oWAzA8tPIbjqg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 892FA50395;
	Sat,  5 Dec 2026 16:07:04 +0000 (UTC)
From: Maoyi Xie via B4 Relay <devnull+maoyixie.tju.gmail.com@kernel.org>
Date: Sun, 06 Dec 2026 00:07:03 +0800
Subject: [PATCH v3 1/2] HID: intel-ish-hid: Reallocate the descriptor
 buffers for a longer response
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
Message-Id: <20261206-ishtp-hid-buffers-v3-1-1dff00637cb7@gmail.com>
References: <20261206-ishtp-hid-buffers-v3-0-1dff00637cb7@gmail.com>
In-Reply-To: <20261206-ishtp-hid-buffers-v3-0-1dff00637cb7@gmail.com>
To: Jiri Kosina <jikos@kernel.org>, 
 Srinivas Pandruvada <srinivas.pandruvada@linux.intel.com>
Cc: Maoyi Xie <maoyixie.tju@gmail.com>, linux-input@vger.kernel.org, 
 Benjamin Tissoires <bentiss@kernel.org>, Zhang Lixu <lixu.zhang@intel.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796486823; l=3392;
 i=maoyixie.tju@gmail.com; s=20261205; h=from:subject:message-id;
 bh=Sr5s/0kWaqZHO5EMMNwffSyXE3akF4PDpv8P2KZVEY4=;
 b=HeAv/h3OJW7eUc3Ht3mh1qGgagdv4NiUtgflqjX95Taf+HFi55oxkfAnNWCV8yK6dv82v7VjX
 0aSfArA0DgCDrb8CNL7AGvvzqtydpbqP41Vxv9w6MVPriK9ypDEykkE
X-Developer-Key: i=maoyixie.tju@gmail.com; a=ed25519;
 pk=ydzJ0f1uQvj5L6EhJ06HNQgqdJc9AbK3VpVFt+TW8R8=
X-Endpoint-Received: by B4 Relay for maoyixie.tju@gmail.com/20261205 with
 auth_id=1755
X-Original-From: Maoyi Xie <maoyixie.tju@gmail.com>
Reply-To: maoyixie.tju@gmail.com
Content-Transfer-Encoding: 7bit

From: Maoyi Xie <maoyixie.tju@gmail.com>

process_recv() allocates hid_descr[i] and report_descr[i] only when they
are NULL. It then copies each response into them with the length of
that response. After an ISH reset, a longer descriptor for the same
index can overflow the buffer allocated for the first response. A
second, longer response to one request does the same.

Size the buffer to the received length with devm_krealloc() before the
copy. Ignore a response whose done flag is already set.
ishtp_hid_parse() may be reading the report descriptor at that point.

Found with a CodeQL-based static analysis tool that we are developing.
Reproduced in a userspace harness under AddressSanitizer. Not tested on
hardware.

Fixes: 0b28cb4bcb17 ("HID: intel-ish-hid: ISH HID client driver")
Cc: stable@vger.kernel.org
Signed-off-by: Maoyi Xie <maoyixie.tju@gmail.com>
Reviewed-by: Zhang Lixu <lixu.zhang@intel.com>
Tested-by: Zhang Lixu <lixu.zhang@intel.com>
Acked-by: Srinivas Pandruvada <srinivas.pandruvada@linux.intel.com>
---
v3:
- No change except the new tags.

I used an LLM to help write the harness and this patch.
---
 drivers/hid/intel-ish-hid/ishtp-hid-client.c | 25 +++++++++++++++----------
 1 file changed, 15 insertions(+), 10 deletions(-)

diff --git a/drivers/hid/intel-ish-hid/ishtp-hid-client.c b/drivers/hid/intel-ish-hid/ishtp-hid-client.c
index 4a56fb3eb366..d521c520178b 100644
--- a/drivers/hid/intel-ish-hid/ishtp-hid-client.c
+++ b/drivers/hid/intel-ish-hid/ishtp-hid-client.c
@@ -68,6 +68,7 @@ static void process_recv(struct ishtp_cl *hid_ishtp_cl, void *recv_buf,
 {
 	struct hostif_msg *recv_msg;
 	unsigned char *payload;
+	unsigned char *descr;
 	struct device_info *dev_info;
 	int i, j;
 	size_t	payload_len, total_len, cur_pos, raw_len, msg_len;
@@ -170,11 +171,13 @@ static void process_recv(struct ishtp_cl *hid_ishtp_cl, void *recv_buf,
 				ish_hw_reset(ishtp_get_ishtp_device(hid_ishtp_cl));
 				break;
 			}
-			if (!client_data->hid_descr[curr_hid_dev])
-				client_data->hid_descr[curr_hid_dev] =
-				devm_kmalloc(cl_data_to_dev(client_data),
-					     payload_len, GFP_KERNEL);
-			if (client_data->hid_descr[curr_hid_dev]) {
+			if (client_data->hid_descr_done)
+				break;
+			descr = devm_krealloc(cl_data_to_dev(client_data),
+					      client_data->hid_descr[curr_hid_dev],
+					      payload_len, GFP_KERNEL);
+			if (descr) {
+				client_data->hid_descr[curr_hid_dev] = descr;
 				memcpy(client_data->hid_descr[curr_hid_dev],
 				       payload, payload_len);
 				client_data->hid_descr_size[curr_hid_dev] =
@@ -195,11 +198,13 @@ static void process_recv(struct ishtp_cl *hid_ishtp_cl, void *recv_buf,
 				ish_hw_reset(ishtp_get_ishtp_device(hid_ishtp_cl));
 				break;
 			}
-			if (!client_data->report_descr[curr_hid_dev])
-				client_data->report_descr[curr_hid_dev] =
-				devm_kmalloc(cl_data_to_dev(client_data),
-					     payload_len, GFP_KERNEL);
-			if (client_data->report_descr[curr_hid_dev])  {
+			if (client_data->report_descr_done)
+				break;
+			descr = devm_krealloc(cl_data_to_dev(client_data),
+					      client_data->report_descr[curr_hid_dev],
+					      payload_len, GFP_KERNEL);
+			if (descr) {
+				client_data->report_descr[curr_hid_dev] = descr;
 				memcpy(client_data->report_descr[curr_hid_dev],
 				       payload,
 				       payload_len);

-- 
2.34.1


