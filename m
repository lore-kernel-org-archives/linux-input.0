Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797092880;
	b=UtvtPRVu3++ZOTsh3lrVMpI21M2c9gsfMUWczmgE+pXQmB7yFhuwhYtHhPL610ApF+Iq
	 OLGwwDfYE3+yHrc5HhNOfN4IPeZJCC6rBatmMkaLf3KPrudob+ZVG3qf39gr5Qskbg5mK
	 O9va+ysSGHk2p4GVaoatwyjnm9YYakdbaaGEcBItfyaSSDf8sDZY7STarWidjOjkC8zg+
	 18jhEjkJbOi/f6Z7LTlddc3F5vI2T9GBnQX1GvtQQiiGutKeQhOeeKzNyQiJDi0BI7hPw
	 n0KGYHVt0wqW/rhjFakywJsEt8s2QdIqGJ7SfymSkkOD3TAccUbXxZUsEyDEGipZNFw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797092880;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-Developer-Signature:
	 X-Developer-Key:Content-Transfer-Encoding;
	bh=BdKfKdV+tuTCCopLC/TighMem9aqKCSaWVI/9BwSIlo=;
	b=MjfrOOUssc1Ja1h1I9u1a0vsJ2811X64cXFL3PhepWdTwhwHcqDot+C1fZ/F1B9OAKdv
	 xFuv8I6GitcCo+rZHs53r59Ghp+kaH8RVbtgWu4PeI0PCSTPRcffIC9Kgyk01qvUsGVEu
	 IhvshCai5jIaBReJF7yvGXIoSyCt1Oy/2XTotzl5PDHjeI1pW9vxtRheSbLkXHgh45LUP
	 VGiJQ/fbknq+wXoz82PSYcJi7jEDgCsObC56N7ngi8r79UuXPJoL/5E67oo+iQmJjKln6
	 Cw2l3zx6BMTlOI1KzxmzK+J+dEmPP95Vcy6mGCH9WKohr/1UFIHOgPKddxk5zIsjbTQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=APbxmTUT;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 942E9606A31A
	for <linux-input@vger.kernel.org>; Sat, 12 Dec 2026 16:28:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=APbxmTUT
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3E14A1F01562;
	Sat, 12 Dec 2026 16:27:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797092880;
	bh=BdKfKdV+tuTCCopLC/TighMem9aqKCSaWVI/9BwSIlo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=APbxmTUTbDxazXRqa6PetpghG5gF5u2p2V/WIpqCD3kXnSgKq64D/M46C/Zg500sB
	 YGxuwa/LO+u3wjozX3nPknWp/VFYhwSZAbjdOn9vc4/WYYxBu+t3/ttF3KPvMwvRiJ
	 24rvsi0cOHy2oKQix6dZYbYxsuwr9xkrCLkqIG/iSyRtOrozMeeWGy6rNYn6bsa0Dn
	 E1dAy/gqzfXsgBxfm6WnE25sgKpnnX/rZ3KDMTSe/+aunWal6RENMQKBfJ1yRNuC8y
	 7zAO3V9c056ElTbLyQloNt6C5h87+pejdbEN7PO5rfIC1976zpbcY9t1he8w4ZcurY
	 2GDN5apYBQcpw==
From: Thorsten Blum <blum@kernel.org>
To: Dmitry Torokhov <dmitry.torokhov@gmail.com>
Cc: Thorsten Blum <blum@kernel.org>,
	linux-input@vger.kernel.org
Subject: [PATCH 2/2] Input: amikbd - use ARRAY_SIZE() in amikbd_init_console_keymaps()
Date: Sat, 12 Dec 2026 17:26:54 +0100
Message-ID: <20261212162655.296507-4-blum@kernel.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261212162655.296507-3-blum@kernel.org>
References: <20261212162655.296507-3-blum@kernel.org>
X-Mailing-List: linux-input@vger.kernel.org
List-Id: <linux-input.vger.kernel.org>
List-Post: <mailto:linux-input@vger.kernel.org>
List-Help: <mailto:linux-input+help@vger.kernel.org>
List-Subscribe: <mailto:linux-input+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-input+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-input+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1083; i=blum@kernel.org; h=from:subject; bh=f2c+4hkrSN6Lid48iXxmvoJa4g5ZJnjmrtLtouSGZv4=; b=owGbwMvMwCUWt7pQ4caZUj3G02pJDNmypX9rfkr7hsXPMnymXXny2sxgjY2lP1fXff+sJ9pjs ILNjW9FRykLgxgXg6yYIsuDWT9m+JbWVG4yidgJM4eVCWQIAxenAExkuSAjw1t2geLmd2Hlx7Xd 1fY2/v1oXHmJfwdX04Ovmybo65St9mdkOP5QKM7FbtNxEc9AsTaVOsMc4+rYNScP+JYKb29jPZj IAwA=
X-Developer-Key: i=blum@kernel.org; a=openpgp; fpr=1D60735E8AEF3BE473B69D84733678FD8DFEEAD4
Content-Transfer-Encoding: 8bit

Use ARRAY_SIZE() in amikbd_init_console_keymaps() so the loop bounds
stay in sync with the arrays.

Signed-off-by: Thorsten Blum <blum@kernel.org>
---
 drivers/input/keyboard/amikbd.c | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/drivers/input/keyboard/amikbd.c b/drivers/input/keyboard/amikbd.c
index ab2b1741c084..9cdd0aebc1d6 100644
--- a/drivers/input/keyboard/amikbd.c
+++ b/drivers/input/keyboard/amikbd.c
@@ -132,16 +132,16 @@ static void __init amikbd_init_console_keymaps(void)
 	unsigned short temp_map[NR_KEYS];
 	int i, j;
 
-	for (i = 0; i < MAX_NR_KEYMAPS; i++) {
+	for (i = 0; i < ARRAY_SIZE(key_maps); i++) {
 		if (!key_maps[i])
 			continue;
 		memset(temp_map, 0, sizeof(temp_map));
-		for (j = 0; j < 0x78; j++) {
+		for (j = 0; j < ARRAY_SIZE(amikbd_keycode); j++) {
 			if (!amikbd_keycode[j])
 				continue;
 			temp_map[j] = key_maps[i][amikbd_keycode[j]];
 		}
-		for (j = 0; j < NR_KEYS; j++) {
+		for (j = 0; j < ARRAY_SIZE(temp_map); j++) {
 			if (!temp_map[j])
 				temp_map[j] = 0xf200;
 		}
