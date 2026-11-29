Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795925132;
	b=rIYvRdW+h06EFPi7HpzLlxDVVMEeU8W4InQaGLf+RrxPuS8bPFU1r62R8Ue03kxRAFpM
	 vxhV0o8zM81fDr2taXOIraYSHAqj7MXktvVZbt3S9sPqpiyw8qA97fw2QH0KUHqdfrl6J
	 HWCzkLBZ6JWfcb/2qqS2S/DaD9BgS4nBbgKCbNr4apeyBB3r2xjS73Aaia0IWLNQL+j5D
	 o3Ohff0fyGEP5Gcem1BcEc4wgC6PLnvb1MRzkjrwS9ebgNuz6QoGfFu7WD2J8J81VTFQ+
	 K1vuh/8AJ7iIFdJdVGel/HNjG7MFix2wPmZnx8AcJwTAYUvjSMEpgFNxr6KUrxmur3Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795925132;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=ZLaeAY/Jg+l85MUcHco0sUqWjnaU2xfdYBMY7rEEAbM=;
	b=V6GUSDEdOKp/FbPbp/tPY4/3Aft3CMe6ZRnW6fydehwM5AcpbwMU+SFP2/Rf0mlBwQDX
	 jDraNyVyZdt59RzX10xX69CKDfb7AiiIbhtQJIvsiNZgMrF2S1+ZWfW2Fr2hbdHjM8NZn
	 9Mk1dnvp7Wr1nmyOrvCb35Ehgwt2kTG8ri/+ya6+hfA1g10jZUwWZfH+dclcq5Qca9kd7
	 DHrfPlaHj6rOVW9clbcaQMon1i9M/6/9Y3LnssRAtSZk4h6lsYGZzf47YURnojkUZDNkS
	 regSuxiUUXORZfSxbJbsR+JgimGauRuoTNjV3DSgtfYBRG8zEt7I61l7vHn4YVou4kw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ya7K1taL;
	arc=none smtp.remote-ip=209.85.214.173
Received: from mail-pl1-f173.google.com (mail-pl1-f173.google.com [209.85.214.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6ED8A606A324
	for <linux-csky@vger.kernel.org>; Sun, 29 Nov 2026 04:05:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6ED8A606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ya7K1taL
Received: by mail-pl1-f173.google.com with SMTP id d9443c01a7336-2f07a960666so69941935ad.1
        for <linux-csky@vger.kernel.org>; Sat, 28 Nov 2026 20:05:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795925132; x=1796529932; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ZLaeAY/Jg+l85MUcHco0sUqWjnaU2xfdYBMY7rEEAbM=;
        b=Ya7K1taLrMJQplaTqsGGcKPGjwdulhIJ86Gie4hbyB5hHCZgKBzq3FS9YqIX9Shmli
         gOhgm6bLEosX0VG+x4P+SGsm/fvrCm7yUV0z4M0v9yf3UuMmDXUcs3RQrLKJx5+x5REt
         lBNyNXha2ososWG9ysyMOygncR8T/15kQGo/I7NWK+DIXzNbEUje8Zcl6RuXU5ZhjCHM
         UCFQqheIKxXccvaJ4tz0EasNFiHZxMhInRkj1BDViC07ZZtZdkye/p6F5Tc1jnFTYjlG
         VBAzsAR8/rimuEmA30N6L2urtQ6A9mT+9dfT02XU85UgtGqMPy1nDkY/WjlewXBkQwKT
         EKNA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795925132; x=1796529932;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ZLaeAY/Jg+l85MUcHco0sUqWjnaU2xfdYBMY7rEEAbM=;
        b=DiTCqIvQE5T3ZVhs8Wi1sTeWdWNW2T4Gf6x9WULBAa3ukSis4MWYmJ67/vr1mBx7cC
         hTgLHmihL8u1Fb9x/9OLSLgok2gV4OLysvv/KBFG2yIC7Ugg1nrk7R43TLMqkJW/yjF0
         WEe9cQengbXN0+ihmG2ZnXR1jD8pOPKGWiJYIVTVUOUP9h2krQAfifIw0xrdgQ3Ip8qu
         EEdkWKN5ewSqBRJPhGWV7XInV05BATHZIwhdEZ4gs83p9jXMjm1WZgq8JQ6k9G0hEXK6
         5KbbsroIS3tP2CXkRE6R+hAjve9wfQMQBnqNdMt5ocii0eBMI6xARjRZ9mV7U4tE9oVv
         5PoQ==
X-Forwarded-Encrypted: i=1; AL+hErGXDYV/aKqwTdgSsBWtQ7tENYH+fS2OuVG/PJQslB/eO1+yuSxdoenFNJbCp+haNDCPU+pl85T5vq3I@vger.kernel.org
X-Gm-Message-State: APuU4Z8Nc/87H3gSkjJVU4BSexI+tm/JwtFHcG3k9I+RQQwDCwcrEHHV
	Bo87pJ+ypmtWOy7KNHnCyN/cbkUsxt78I2dYAz2clbZld6YvOKE2lQdv
X-Gm-Gg: AZFdTZea47QnBx9S/XSFsSJUNwTDG9BDE8HLyqAJ4ieHHuKKGbzNcJ6MgB0ZehVywgx
	BXXE7+33KjIGdMSMpvdjj8AAGXNrkBXOXnEQ+m6KgxrGfpIi9u0WoqsIiMhqD9hHPXxh4U2cvdj
	5FQdUGdwC7aRumjFmrD7m1uIHeyFTwUJpt/JOts5SrgYSxY7LGY9Ool0/JNeeNG6zzdhP/CxG0g
	r8aDRCMCfxfPbYONy2adzvM8BLyL0L0DjuzEhcg8uYqiYx6TfQasU637lWdLxeLcUwxvkF7Cq0+
	LYoUQcMGVDZmyYfyfZc+MBA5vncZPFMcR04bSjERBzS+0JPepDrjmRysUi67lof6cdbjPTairl3
	eKO7HvdOaJx6i8Xy5sS8a+hpdgBxnB7fOa2RCD3Kv2ZFoH6x1RLNkRpuHTlNOmtJPTtdfk0XiqI
	7dNARGlQv1WVL3Lmls3v0UBy57rHQRHASWeIzxnCXE7DsXWqdoL/go10gwnUXjtgBP/L79PSEqs
	A97NsVVSCsif//X7tqugACFfaIgKSFlis3dEF1xvuWifboOuYaAcYxyUTe7Ps1uODPMCx+NqPJi
	Mw6pVuETwegtt3VDxjpPll46Kys=
X-Received: by 2002:a17:903:37cc:b0:2f0:4ebf:84e3 with SMTP id d9443c01a7336-2f04ebf86e9mr267547765ad.60.1795925131753;
        Sat, 28 Nov 2026 20:05:31 -0800 (PST)
Received: from localhost ([2001:19f0:8000:4ce8:5400:7ff:fe0e:e6b2])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f03f0c2ad2sm144401435ad.16.2026.11.28.20.05.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 28 Nov 2026 20:05:31 -0800 (PST)
Date: Sun, 29 Nov 2026 12:05:19 +0800
From: Inochi Amaoto <inochiama@gmail.com>
To: "GUO Ren (XuanTie)" <guoren@kernel.org>, 
	Thomas Gleixner <tglx@kernel.org>, Radu Rendec <radu@rendec.net>, Paul Walmsley <pjw@kernel.org>, 
	Palmer Dabbelt <palmer@dabbelt.com>, Albert Ou <aou@eecs.berkeley.edu>, 
	Alexandre Ghiti <alex@ghiti.fr>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Inochi Amaoto <inochiama@outlook.com>, Inochi Amaoto <inochiama@gmail.com>, 
	Samuel Holland <samuel.holland@sifive.com>, Vladimir Kondratiev <vladimir.kondratiev@mobileye.com>, 
	Chen Wang <chen.wang@linux.dev>
Cc: linux-riscv@lists.infradead.org, linux-kernel@vger.kernel.org, 
	devicetree@vger.kernel.org, linux-csky@vger.kernel.org
Subject: Re: [PATCH 3/3] irqchip/aclint-sswi: Add csky,c900-aclint-sswi
 support
Message-ID: <awuke71vXaYqRWnp@inochi.infowork>
References: <20261129-sswi-v1-0-003d9b8b9588@kernel.org>
 <20261129-sswi-v1-3-003d9b8b9588@kernel.org>
X-Mailing-List: linux-csky@vger.kernel.org
List-Id: <linux-csky.vger.kernel.org>
List-Post: <mailto:linux-csky@vger.kernel.org>
List-Help: <mailto:linux-csky+help@vger.kernel.org>
List-Subscribe: <mailto:linux-csky+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-csky+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-csky+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261129-sswi-v1-3-003d9b8b9588@kernel.org>

On Sun, Nov 29, 2026 at 03:25:22AM +0000, GUO Ren (XuanTie) wrote:
> Add a match entry for the "csky,c900-aclint-sswi" compatible of the
> XuanTie C9XX SSWI device. It is identical to the device matched by
> the deprecated "thead,c900-aclint-sswi" compatible, so use the
> generic probe.
> 
> Signed-off-by: GUO Ren (XuanTie) <guoren@kernel.org>
> ---
>  drivers/irqchip/irq-aclint-sswi.c | 1 +
>  1 file changed, 1 insertion(+)
> 
> diff --git a/drivers/irqchip/irq-aclint-sswi.c b/drivers/irqchip/irq-aclint-sswi.c
> index f48f042dccdf..9dc2b31f880c 100644
> --- a/drivers/irqchip/irq-aclint-sswi.c
> +++ b/drivers/irqchip/irq-aclint-sswi.c
> @@ -181,3 +181,4 @@ IRQCHIP_DECLARE(mips_p8700_sswi, "mips,p8700-aclint-sswi", generic_aclint_sswi_e
>  IRQCHIP_DECLARE(nuclei_ux900_sswi, "nuclei,ux900-aclint-sswi", generic_aclint_sswi_early_probe);
>  IRQCHIP_DECLARE(spacemit_k3_sswi, "spacemit,k3-aclint-sswi", generic_aclint_sswi_early_probe);
>  IRQCHIP_DECLARE(thead_aclint_sswi, "thead,c900-aclint-sswi", generic_aclint_sswi_early_probe);
> +IRQCHIP_DECLARE(csky_aclint_sswi, "csky,c900-aclint-sswi", generic_aclint_sswi_early_probe);
> 
> -- 
> 2.43.0
> 

LGTM.

Reviewed-by: Inochi Amaoto <inochiama@gmail.com>
