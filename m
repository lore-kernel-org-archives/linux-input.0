Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796077752;
	b=Z/kqfpKh4l2xT+72+7PNE84gK5djuA6kXRuxumLBqjKr2VnbV+H1kH8ctqUqrInrqRxa
	 1ZpPlYGK23XOmmNSL80wqaF18IYNyY/qSRc+3Oh+CoJZAzbOShtP7TsRny5T0VCoudTMn
	 lnrFlP3k7BqbKRlzjQ9FicP3s1h6Mry11/+z/OkS6r30aRk/Bw++l+CfFbk9kwQfz4OLa
	 X6horH1aQj8a5ZOtci+ZP7heCvYC8AA0tzx5wOZduUwAjdl6Dk00yJ8PXhUgCer0rs5jy
	 ZlWX4iW+nHOTZ1X2U/yR8W2h8toDzqgHa/MpK/A3+MjmxKxY4yCM3OYrnulcxkvv+Uw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796077752;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=/icVKBtmpLDHiJd6FSQxM8PaiEg6Zm8nwEpW45HtwTs=;
	b=VRJj5lwrzl1ff9MTErClg7He/GAz8/pZdRLzkwvF0D7beP7IJX+Ck/WiQKrymY8bRdz0
	 C6z9dN8321YT9ocL1bFKYcveLwEndiRB+85Z0Ape2POAcxDAr+0p9WYCC6WMJqKlcFIl3
	 /ma3dEd0w7sPdbNh9lr0eIqXuD+oAsaVyydMmxyA5wmITTieDAFj3fp6AYKelG9qfiKd4
	 BT0f0ymlTiNcrR/zek7Wwqc+1sQaGBOVqFf8tJhQxz1IWw7cbCc53bHTca37B4eUIAU8o
	 CFAJ4OEh2sfvXRZpzO4qkPiyR5eLsUSb2+GptFDp22kwcKTnqOW/ZepDOniu92A28uQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UzrnlgJV;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4D403606A31A
	for <linux-input@vger.kernel.org>; Mon, 30 Nov 2026 22:29:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UzrnlgJV
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796077751;
	b=hS4ubP2NzrxrPyj/Bl5AxXiepKJu1IabUGqfTv/zj7A0imKWA/isbZ7TqEjxtfRc6OvT
	 dtnt12WQd+sCfrgn07TYYjgKRelAbMcMOsAHe/qOC6UlnepLVO2QLiTESP3A8D2OZJmuc
	 r3ubSmnMi7k1Rk12zH/BnIVGN5jamFlVlj55PgmBhvNCFlvZ5bXQSGItHthIvqTosTJUn
	 J8V3gAKjAw9FkyxynEvxNE6pnuCGZ6Ailvgc6Zg1tGpDu1B8NzF6Eb1k+DZ7g9sW9Cq/h
	 oZiAk6JHm8+klrLZtNKTBuZRINUA5HvR/+tcewv/boUlQd+yiBoK+A+FW1B77oxBi4A==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796077751;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=/icVKBtmpLDHiJd6FSQxM8PaiEg6Zm8nwEpW45HtwTs=;
	b=cV1TrpGZD9bSqD9jyeimzzEZiD5N10N5Cpy/azZJjJ/VJMqiRezvJtBzTk6JxDE4h3+5
	 k/INCE+i9zhvdm2LLKJ80cjTQJI2EswCh0DmitQzb6Ji5QXoNSFmLcuozE13vUeYrI/iB
	 Yd1u7KsACWzIBd4/eEBHBSNY0kkAgDRs1A8W18RlCeFXSd8LGQxFWLsPD35W+yi2m6LRv
	 S/zPMGv3fWZqiEh9U+1KB9NbTlgHY9G7Un39wzqWXq7XRZRx/q1uXhlXhYg72lV2W8WII
	 moqohujTflIfOa85adI3QC8FiWlFO+NMQp+t8I+5GNnrSZKsCnGISF+Jc785vfPzdyw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 7E9FC1F00897;
	Mon, 30 Nov 2026 22:29:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796077751;
	bh=/icVKBtmpLDHiJd6FSQxM8PaiEg6Zm8nwEpW45HtwTs=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=UzrnlgJVNinlvTLh1y7GWcHxt6HuwJz/Y/MzQfsmrDTZ7uNrsKvdbVW6Q+9atkcnN
	 owvLz8+pL0RpKGLkQX23pKtMv0bzR2jhRaW7xt6kgDYFPvRW9h97MB33SgRanWY9PZ
	 ipkYsI21HRsBqTzfvtrTPtXqK7GctSRucheSdC5VgZvKiXgouk5iLS3MdaXwwZR87P
	 65V4UWRs+Qeo1bkU2O1KG7mCAA7/P8tiZFyKYnk8ccsKs5q7Q4OiJdH3ctzFBM0duA
	 GtdiiE0j+HF4lzIkesjSom3Wav10ycP+bKKV1xAgoTs3qx/gqNXhch1z5TObDKd/uU
	 3R9uxEU6jPHCw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 143C04EA0E;
	Mon, 30 Nov 2026 22:29:02 +0000 (UTC)
From: Arina Kharlamova via B4 Relay <devnull+arina.kharlamova.mbzuai.ac.ae@kernel.org>
Date: Tue, 01 Dec 2026 02:29:00 +0400
Subject: [PATCH v2] Input: bma150 - Fix runtime PM usage count leak in open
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
Message-Id: <20261201-s2p-c10-v2-1-7345a0bb3aff@mbzuai.ac.ae>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/2WNQQ6CMBBFr0JmbQlTGhJdeQ/DYugMMiYCaaFRC
 XcXcOnyJe+/v0CUoBLhki0QJGnUod/AnjLwHfV3Mcobgy1shWjPJtrReCwMti1zWZXshGGzxyC
 tvo7Srf5xnJuH+Gmf70ancRrC+7hKuHv/1YQGDTlx3lHpmfj6bD4zaU4+J4F6XdcvckF3QrMAA
 AA=
X-Change-ID: 20261129-s2p-c10-1ffdd363d4ed
To: Dmitry Torokhov <dmitry.torokhov@gmail.com>
Cc: linux-input@vger.kernel.org, 
 Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796077741; l=2005;
 i=arina.kharlamova@mbzuai.ac.ae; s=20261123; h=from:subject:message-id;
 bh=I4ByVt07Q7MvQmaYYztUEYmZi/zG/D5pagnJYwXBHfE=;
 b=EZ2mXsSrbHPFoL2Q+dVDJ5gd+G1EHsrf04eZdk7fvuQnP2igpZA8Fu0sgKGqfP10FVLkayq1C
 TC4kRRzlgXtBoD48GFPekmc+KJGpDEf3s3EnXTn3K7mI0/NB3pRZD9d
X-Developer-Key: i=arina.kharlamova@mbzuai.ac.ae; a=ed25519;
 pk=DzQWwMpUtJvSDuzprqvRdbrC72n4Sq8dW6cq3NRt2Mk=
X-Endpoint-Received: by B4 Relay for arina.kharlamova@mbzuai.ac.ae/20261123
 with auth_id=1625
X-Original-From: Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>
Reply-To: arina.kharlamova@mbzuai.ac.ae
Content-Transfer-Encoding: 7bit

From: Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>

pm_runtime_get_sync() keeps the usage count raised even when it fails,
and bma150_open() returns on that error without dropping it. The same
happens when bma150_set_mode() fails. The input core does not call
close() after a failed open(), so every failed open leaks one count.

Use pm_runtime_resume_and_get(), which drops the count when it fails,
and put the reference when setting the mode fails.

Fixes: c17ca3f5a2c9 ("Input: add driver for Bosch Sensortec's BMA150 accelerometer")
Signed-off-by: Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>
---
Found by checks derived from the spec2patch kernel API specifications,
with the help of an AI coding assistant (Claude); I reviewed the
analysis and the fix.
---
Changes in v2:
- Use pm_runtime_resume_and_get() and a plain pm_runtime_put() (Dmitry).
- Link to v1: https://patch.msgid.link/20261129-s2p-c10-v1-1-a4e4c4a3cdad@mbzuai.ac.ae
---
 drivers/input/misc/bma150.c | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/drivers/input/misc/bma150.c b/drivers/input/misc/bma150.c
index 16aecc9b5ef4..c14ce8862697 100644
--- a/drivers/input/misc/bma150.c
+++ b/drivers/input/misc/bma150.c
@@ -346,8 +346,8 @@ static int bma150_open(struct input_dev *input)
 	struct bma150_data *bma150 = input_get_drvdata(input);
 	int error;
 
-	error = pm_runtime_get_sync(&bma150->client->dev);
-	if (error < 0 && error != -ENOSYS)
+	error = pm_runtime_resume_and_get(&bma150->client->dev);
+	if (error)
 		return error;
 
 	/*
@@ -356,8 +356,10 @@ static int bma150_open(struct input_dev *input)
 	 */
 	if (bma150->mode != BMA150_MODE_NORMAL) {
 		error = bma150_set_mode(bma150, BMA150_MODE_NORMAL);
-		if (error)
+		if (error) {
+			pm_runtime_put(&bma150->client->dev);
 			return error;
+		}
 	}
 
 	return 0;

---
base-commit: 25faec9ce61c01fb45abf812a222c5b43c3cd5c5
change-id: 20261129-s2p-c10-1ffdd363d4ed

Best regards,
--  
Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>


