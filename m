Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795922807;
	b=nRFLfTkmyz5t8BBIesApDIOiFAyx0cyDCf8fzg58a2psj2vdYQ7pjQuMzvWIg9M9Ta4g
	 Ek0xU1/y8JNK2dR2jLCSpAzS4fH/kj/uNnBfgNvhmrSidr6eVD1KDyXAsAXwUqnL9Bbjo
	 aJi/v26s4yRdlFW0+YCxiKY0SucNadYFU4wlbK2yPY+dO9iKre/qVPtKbPaYznUtbz6KV
	 8W3nQoyjStKu4G6maafRPjB+j83L25BqpPD52u7YA+UR6+evhVkEgDbjEIt9AlqI22KBE
	 xwQ0wjmykUKeqb6kMlstMvxKE5nTMJiQAho9ndjQAq6LbtgeZEKzAyQwVNF1Dc53A0w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795922807;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer;
	bh=3vP/P6WH3DHR33aooOZ0ZqXR+fPCs+f/IKFyzTJ4X5M=;
	b=Xfixj2pF0F6E9r93Hx24Qtx97K9ee2DboaK0EzEwaSY0YY46M6V28MUFdBv/h3E/Mrx0
	 AtPcDCwQaSpULJySn6dgKuGO6uOIMqB41SAZcX0UZRsHWoZTrRrdvoeOx0g48NS2mo4Pp
	 RIJd4hyJWTFulec+pKGaX7Fn9lWyEPC7zB0LUKV55E2qzad2iCsP6vyKEF7hD7XdA1G1v
	 RL9KLwMiFCxAWF1ejXCt0a2o+YNzd5fNtEZdbRHM4/ClQzCjat687H+SGvonuqRgUX2RA
	 8t5g8wdL4uUY+OYp375EtPhtI6FcHVpG8cEiMfF3/tNJ4YSNwxVtO3LSGGojLv34Ujg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Uuizm5sD;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F400A606A326;
	Sun, 29 Nov 2026 03:26:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Uuizm5sD
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D324B1F000C1;
	Sun, 29 Nov 2026 03:26:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795922806;
	bh=3vP/P6WH3DHR33aooOZ0ZqXR+fPCs+f/IKFyzTJ4X5M=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=Uuizm5sD1IVVQRqaJkttdqSQjgwS36evovP8gSPB6sOnf7/H/WlfMbvHi7uSod1eX
	 UqruzWtVYN+ZSBDPZNiI/dLNY1t3TLijOj1hleeGhersiHvkVajlCXes6lZXumhluL
	 Hij0rwAEuvh4iwTrNwCxqIIPNODAlcs+GpnCJSnjpJTcBRaghAVbbzqPlFEFib5d3n
	 DqKiS3LkHTSkhpWphn1t9Dz1UH8PETiLF64jpFG3qkc2oPkOEj5552XLHwg5wkyQiT
	 jZFcsRr4/bSIbiRbJXTLZi4bpzLqtcqZmImF6TWXnOb/GnSZKAtpxvuHkaSiM3RTT5
	 2c6QxJDfw4X/g==
From: "GUO Ren (XuanTie)" <guoren@kernel.org>
Date: Sun, 29 Nov 2026 03:25:22 +0000
Subject: [PATCH 3/3] irqchip/aclint-sswi: Add csky,c900-aclint-sswi support
X-Mailing-List: linux-csky@vger.kernel.org
List-Id: <linux-csky.vger.kernel.org>
List-Post: <mailto:linux-csky@vger.kernel.org>
List-Help: <mailto:linux-csky+help@vger.kernel.org>
List-Subscribe: <mailto:linux-csky+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-csky+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-csky+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261129-sswi-v1-3-003d9b8b9588@kernel.org>
References: <20261129-sswi-v1-0-003d9b8b9588@kernel.org>
In-Reply-To: <20261129-sswi-v1-0-003d9b8b9588@kernel.org>
To: Thomas Gleixner <tglx@kernel.org>, Radu Rendec <radu@rendec.net>, 
 Paul Walmsley <pjw@kernel.org>, Palmer Dabbelt <palmer@dabbelt.com>, 
 Albert Ou <aou@eecs.berkeley.edu>, Alexandre Ghiti <alex@ghiti.fr>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Inochi Amaoto <inochiama@outlook.com>, 
 Inochi Amaoto <inochiama@gmail.com>, 
 Samuel Holland <samuel.holland@sifive.com>, 
 Vladimir Kondratiev <vladimir.kondratiev@mobileye.com>, 
 Chen Wang <chen.wang@linux.dev>
Cc: linux-riscv@lists.infradead.org, linux-kernel@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-csky@vger.kernel.org, 
 "GUO Ren (XuanTie)" <guoren@kernel.org>
X-Mailer: b4 0.16.0

Add a match entry for the "csky,c900-aclint-sswi" compatible of the
XuanTie C9XX SSWI device. It is identical to the device matched by
the deprecated "thead,c900-aclint-sswi" compatible, so use the
generic probe.

Signed-off-by: GUO Ren (XuanTie) <guoren@kernel.org>
---
 drivers/irqchip/irq-aclint-sswi.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/irqchip/irq-aclint-sswi.c b/drivers/irqchip/irq-aclint-sswi.c
index f48f042dccdf..9dc2b31f880c 100644
--- a/drivers/irqchip/irq-aclint-sswi.c
+++ b/drivers/irqchip/irq-aclint-sswi.c
@@ -181,3 +181,4 @@ IRQCHIP_DECLARE(mips_p8700_sswi, "mips,p8700-aclint-sswi", generic_aclint_sswi_e
 IRQCHIP_DECLARE(nuclei_ux900_sswi, "nuclei,ux900-aclint-sswi", generic_aclint_sswi_early_probe);
 IRQCHIP_DECLARE(spacemit_k3_sswi, "spacemit,k3-aclint-sswi", generic_aclint_sswi_early_probe);
 IRQCHIP_DECLARE(thead_aclint_sswi, "thead,c900-aclint-sswi", generic_aclint_sswi_early_probe);
+IRQCHIP_DECLARE(csky_aclint_sswi, "csky,c900-aclint-sswi", generic_aclint_sswi_early_probe);

-- 
2.43.0

