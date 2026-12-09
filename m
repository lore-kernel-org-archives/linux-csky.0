Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.48
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796817878;
	b=uen4hbzlhl2Zq8jgnSwsThqtIBAZZRom5+4kWuCjSNIREhl4DMpyg0JR4oxaBp8C0LLK
	 Q5iTycWM8Lhiy+x46kRg0CXVTtBgwR62wpo9aJOjzjvTse/JWiMEYVOkfeK5O86O5Tip9
	 u+oGMBiTzkhvEhDzQ4zdL3g7xRZbg3CnMPx0dpcJ7ox7ShcJcTXxpVYq5/pCNU2UeBEbx
	 pOQCF4j1aCmBq/yCK1YDUy8dYUHzMbiS4xchFNfXyAls02Zr5mtVYDWziHtr2ttpYZyV1
	 10mlB+7QOKRwpSnFieLYZR6o5BsymmFi/tLYocuVueSBYXRJ71R+grHuZoUJHhirAyw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796817878;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=OeOJjO/dsVOiRYuRKN5KP6NDkPGG0Gc5zjJmPpRCm5o=;
	b=Inpe+KCM/DgPzEwthXUWI8/lxXaQHT2k2d3IaWApy90EnZ8vIJqfUX/5eXLGHV55xGCp
	 txnhHmeGX4DX7l1Fxv7H+uWpSrHYkNBhQsmaYwyL4FSnp207BjVKcLaCLkxW/p0qYI+SV
	 49WQsfyzFYBgJBZNxEIopMp7AfT7AZItxZ8efBq3sZVQ85NUPX5OQ3k6MK6J5gCznAzPp
	 57AhapIzDPwV8Fy3LYw/pdrZJPMzBFyLLIgT+Jzhi2pwZJrqyiqdR/OR17M7SDWjf+GOb
	 Hs2yz01TWekn0ih43XGGSuzCO4S5R3FpVjIMhUADtmnO3B2AXe4M9tvDFCHtVSgTZfQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=brainfault.org;
	spf=none smtp.mailfrom=brainfault.org;
	dkim=pass header.d=brainfault.org header.i=@brainfault.org header.a=rsa-sha256 header.s=google header.b=YUkhf0fW;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.48
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6B6CE606A685
	for <linux-csky@vger.kernel.org>; Wed,  9 Dec 2026 12:04:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6B6CE606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=brainfault.org
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=brainfault.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=brainfault.org header.i=@brainfault.org header.a=rsa-sha256 header.s=google header.b=YUkhf0fW
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4ba013938d7so5836195e9.2
        for <linux-csky@vger.kernel.org>; Wed, 09 Dec 2026 04:04:37 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796817876; cv=none;
        d=google.com; s=arc-20260327;
        b=PyCrDRpzVgqOt3JI1t2ZY2kUlCmvQqvGKifSQn/ogeaq5jIHn8Cvuoo8lN0OG1Iq0l
         0HdjNvAwjIrR+y4ojwBd7WshbnPkB8pvzasrs9rKNTu60E7MKmU7FpNDUDsQerSM1wVY
         nl2No13ctpfzV1lDphtdWh3YLJgyFBcJ1Np7TFCnSrGSh9TYdNZ8nvI11dqRMMXDIOJH
         DcmeDi784z+Yf3qiYKHnJWf0ylQkh94pdxmTvRwzp9L/XpwdUZHtHR+EkB3De9OHDr1W
         DBU1qbe0gGttBXHyWZ7OiLxBUwJXjUxWIWqjYnDqsU4ZH0KJ4NMfq+1eJ6G+D67T2n6Y
         dYPw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=OeOJjO/dsVOiRYuRKN5KP6NDkPGG0Gc5zjJmPpRCm5o=;
        fh=7mD2ST3G34+uaf9xn6WyT7pI2aIYSLCP4o3kMwPlnxo=;
        b=grKj0+as/nBPaRIbVhFNMU0bDJ7/PXTeV2kAJv2UB7NQJUGL4sw7w1cVAb04pTxW7b
         mfJWDIdqffsDHKcPWNkJjga7f0B6hzYzYP4nOBzhc8G5YWATsEPwoN2N2Zd7kqFYzyeq
         7cfAAwNXG9wtBKKzIGcGHn6OXEQf0qFTMwUh3fCMvb9a9L79L08jtyT00O0h1fo4rOHo
         mCjyHjCalmdXDY2TQeUIctj2MLZVJCQuy5wv/GWO0FT/b1dYtVZxZOgU3bsQWvuWAcg2
         WthqSQ0ReUWNt+Zz2wu+oQGs4a/cN+qQQvW+bDkEigCISW/qht1bjtZ+bo0PyyZD419c
         M4Lg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=brainfault.org; s=google; t=1796817876; x=1797422676; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=OeOJjO/dsVOiRYuRKN5KP6NDkPGG0Gc5zjJmPpRCm5o=;
        b=YUkhf0fWAw2qmGgoQ0JjsWv6hDlYwKJ1PP5l+DV6SfpIQkIEUV6UjavuJRdb9Yqjc1
         32hhZ3TgoIzyZUVUrLLaKqy5NBzqI9kPDoBay2BA/hR7ylAhVnGJA7alLqUiNtZDQjH8
         nSa8uQhRkQOMBlJeHgeEKKXKzOrO2lIFCj1GEE3qZiIS5nREOA1RsdHaZKqQTT0F0v8P
         fLix6jPCqxl7Pjd3ss/2nn5z/Z3YQcMN6R6fehAZOVrXkiwJYjaBU3GlRX/Xr+tKpFoG
         4K1B2812YFvW+W9jyG4MP4UdH3WyABHbilgphzhOn5o/lAB1QixKFeIVLJUqWuT8hG1x
         UmKg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796817876; x=1797422676;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=OeOJjO/dsVOiRYuRKN5KP6NDkPGG0Gc5zjJmPpRCm5o=;
        b=XyogGzv4fkmco0dkXxv1J4nzfAMqkU5pMHyB9SA/3MAPICg8RG9LWggUGYTAoTpSgt
         Tj0qB3EAtH222mvEfLWybHmZo6Mp6kpfndBRAUPoZ4LUXt0LUaWvENMCJpO5ZV0cxfbi
         mGaZ2hTPW8dPFDqLq1Ooist0FwKpFa/QkyzgMGGWG24hCJ6pYG6f1U6Zle0Q57g8ZOmP
         4hG59ibvyhpOq156p5zKfA/5hHqjwXk6B0ySzfF4cHpETz5gVpC/HZykv3bSmNuMNm0c
         izJRk8XQqe/sJKfa/DKyS7fj7AcJ97m+Il9HKdul1h5noltizGVveRY8bJ71l42VMSXg
         JPng==
X-Forwarded-Encrypted: i=1; AL+hErFGj9Fnstu/dEa1URSuKTtr3cMc/0a2LtWullN4jUX2UD2G6DE5g84kB7ECt350xPopHGwwCidGxdbq@vger.kernel.org
X-Gm-Message-State: APuU4Z/CsPs2rZS4Dw9PoFmJWZjtNCJVJrh/R7IRKv+wMnicymwT+x5G
	vj4UvA3/Z89cXUpu1QuM8lhM2VzolO1GbhHuBobvUksYx5Sjw0/kkFS/zSgo/qjy7AyBM4JhxPe
	2H/383L93j4GtUS8hh/3l/HAcPvOReGoToOONYyHkhQ==
X-Gm-Gg: AZFdTZdJrOcGsMWggtIs2QvSsye7fdm0y9bBAU8g/4IMvmvgJ1HBTlIfHeKmS/AkiTY
	hbxJUiEMLJ6iKQX481+p+hsYVuiQGrKibfjCVbQcWe7fxmaKfSei7WGSEVKrZXIPhCxAnaIjjmM
	Owoa1zjR8ZI92wC2g5nTTRwlQiVY/GDu7mjNhohzcFfJ4A/ow+nrme61xgk408M92EbGyGh/oy1
	TqkVGXFjQHq/CNMV8A8Q7uMoHKmzw+nApvE06+4oKsyooRVRzoP3ug3sB2N23WTcIC/b9ooL9RU
	RIluIKQadFwpZkaOEQ3Ff3RU4ZnAh5O4GrxnmYs/U/i2uf9m1QxSRpVLTDybHtZpX0cKTGQm8oe
	rQCB/35yyfb3RAdD5kvJhTEwROxiTzucqn7PPkrEFFyjcjQkYcYyfgFRqQ1rmsBXdqHu02/S+Gs
	JY5z58zon49daEf/7BYQCuBanx09EIwbne1rR2Go009FBDVOI8bjyE9J28PQr+D9U3SAF/mpGDA
	a8ufg==
X-Received: by 2002:a05:600c:c48f:b0:4bb:aa4f:c027 with SMTP id
 5b1f17b1804b1-4bc0ec7006fmr50694105e9.0.1796817875531; Wed, 09 Dec 2026
 04:04:35 -0800 (PST)
X-Mailing-List: linux-csky@vger.kernel.org
List-Id: <linux-csky.vger.kernel.org>
List-Post: <mailto:linux-csky@vger.kernel.org>
List-Help: <mailto:linux-csky+help@vger.kernel.org>
List-Subscribe: <mailto:linux-csky+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-csky+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-csky+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261208-fix-cpuhp-state-names-v2-0-c358f263e6de@csail.mit.edu> <20261208-fix-cpuhp-state-names-v2-9-c358f263e6de@csail.mit.edu>
In-Reply-To: <20261208-fix-cpuhp-state-names-v2-9-c358f263e6de@csail.mit.edu>
From: Anup Patel <anup@brainfault.org>
Date: Wed, 9 Dec 2026 17:34:19 +0530
X-Gm-Features: Aa3M54oXnhjtAyU12SJv5Zwcfs7-pV9ZpHc0jt_xB9YaOLbCfg-rJyYQlo3fr6w
Message-ID: <CAAhSdy3gnV=k0Q62r7cN-r32pkyZHujt-wMXyXH5pHkCnsFh+A@mail.gmail.com>
Subject: Re: [PATCH v2 09/15] irqchip/riscv-aplic, hotplug: Update name &
 callbacks to match their hotplug states
To: "Srivatsa S. Bhat (Microsoft)" <srivatsa@csail.mit.edu>
Cc: Jassi Brar <jassisinghbrar@gmail.com>, Michal Simek <michal.simek@amd.com>, 
	Saeed Nowshadi <saeed.nowshadi@amd.com>, Tanmay Shah <tanmay.shah@amd.com>, 
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>, Paul Walmsley <pjw@kernel.org>, 
	Palmer Dabbelt <palmer@dabbelt.com>, Albert Ou <aou@eecs.berkeley.edu>, 
	Alexandre Ghiti <alex@ghiti.fr>, Heinrich Schuchardt <heinrich.schuchardt@canonical.com>, 
	Anup Patel <apatel@ventanamicro.com>, Conor Dooley <conor.dooley@microchip.com>, 
	Caleb James DeLisle <cjd@cjdns.fr>, Daniel Lezcano <daniel.lezcano@kernel.org>, 
	Thomas Gleixner <tglx@kernel.org>, Maxime Coquelin <mcoquelin.stm32@gmail.com>, 
	Alexandre Torgue <alexandre.torgue@foss.st.com>, Herve Codina <herve.codina@bootlin.com>, 
	Chris Packham <chris.packham@alliedtelesis.co.nz>, 
	Markus Stockhausen <markus.stockhausen@gmx.de>, Sander Vanheule <sander@svanheule.net>, 
	Lorenzo Pieralisi <lpieralisi@kernel.org>, Sudeep Holla <sudeep.holla@kernel.org>, 
	Ulf Hansson <ulfh@kernel.org>, "Rafael J. Wysocki" <rafael@kernel.org>, 
	Christian Loehle <christian.loehle@arm.com>, Atish Patra <atishp@rivosinc.com>, 
	Suzuki K Poulose <suzuki.poulose@arm.com>, Mike Leach <mike.leach@arm.com>, 
	James Clark <james.clark@linaro.org>, Leo Yan <leo.yan@arm.com>, 
	Alexander Shishkin <alexander.shishkin@linux.intel.com>, Yeoreum Yun <yeoreum.yun@arm.com>, 
	Radu Rendec <radu@rendec.net>, =?UTF-8?B?QmrDtnJuIFTDtnBlbA==?= <bjorn@rivosinc.com>, 
	Lee Jones <lee@kernel.org>, Pavel Machek <pavel@kernel.org>, 
	Griffin Kroah-Hartman <griffin@kroah.com>, Lukasz Luba <lukasz.luba@arm.com>, 
	Jens Wiklander <jenswi@kernel.org>, Sumit Garg <sumit.garg@kernel.org>, 
	Andrew Morton <akpm@linux-foundation.org>, Zqiang <qiang.zhang@windriver.com>, 
	Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, 
	Arnaldo Carvalho de Melo <acme@kernel.org>, Namhyung Kim <namhyung@kernel.org>, 
	Mark Rutland <mark.rutland@arm.com>, Jiri Olsa <jolsa@kernel.org>, Ian Rogers <irogers@google.com>, 
	Adrian Hunter <adrian.hunter@intel.com>, Guo Ren <guoren@kernel.org>, Mao Han <han_mao@c-sky.com>, 
	Mete Durlu <meted@linux.ibm.com>, Heiko Carstens <hca@linux.ibm.com>, 
	Vasily Gorbik <gor@linux.ibm.com>, Alexander Gordeev <agordeev@linux.ibm.com>, 
	Christian Borntraeger <borntraeger@linux.ibm.com>, Sven Schnelle <svens@linux.ibm.com>, 
	linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	Palmer Dabbelt <palmer@rivosinc.com>, linux-riscv@lists.infradead.org, 
	linux-mips@vger.kernel.org, linux-stm32@st-md-mailman.stormreply.com, 
	linux-renesas-soc@vger.kernel.org, linux-pm@vger.kernel.org, 
	coresight@lists.linaro.org, linux-leds@vger.kernel.org, 
	op-tee@lists.trustedfirmware.org, linux-perf-users@vger.kernel.org, 
	linux-csky@vger.kernel.org, linux-s390@vger.kernel.org, 
	Prasanna Kumar T S M <ptsm@linux.microsoft.com>, Saurabh Sengar <ssengar@linux.microsoft.com>, 
	Thara Gopinath <tgopinath@linux.microsoft.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 8, 2026 at 2:02=E2=80=AFPM Srivatsa S. Bhat (Microsoft)
<srivatsa@csail.mit.edu> wrote:
>
> The APLIC direct-mode driver registers its CPU hotplug callbacks at
> CPUHP_AP_ONLINE_DYN, but labels the state "irqchip/riscv/aplic:starting".
> This is misleading because the 'starting' suffix denotes the earlier,
> interrupts-disabled STARTING section, and not the ONLINE section.
>
> Rename it to "irqchip/riscv/aplic:online", following the naming
> convention documented in Documentation/core-api/cpu_hotplug.rst.
>
> Also, rename the registered CPU hotplug startup and teardown callbacks
> to match the states that they are associated with.
>
> No functional change intended, except for the update to the name string,
> which gets reflected in sysfs output and instrumentation.
>
> Reviewed-by: Prasanna Kumar T S M <ptsm@linux.microsoft.com>
> Signed-off-by: Srivatsa S. Bhat (Microsoft) <srivatsa@csail.mit.edu>

LGTM.

Reviewed-by: Anup Patel <anup@brainfault.org>

Regards,
Anup

> ---
>  drivers/irqchip/irq-riscv-aplic-direct.c | 10 +++++-----
>  1 file changed, 5 insertions(+), 5 deletions(-)
>
> diff --git a/drivers/irqchip/irq-riscv-aplic-direct.c b/drivers/irqchip/i=
rq-riscv-aplic-direct.c
> index bfd11a884316..2b58db452824 100644
> --- a/drivers/irqchip/irq-riscv-aplic-direct.c
> +++ b/drivers/irqchip/irq-riscv-aplic-direct.c
> @@ -181,7 +181,7 @@ void aplic_direct_restore_states(struct aplic_priv *p=
riv)
>                 aplic_idc_set_delivery(per_cpu_ptr(&aplic_idcs, cpu), tru=
e);
>  }
>
> -static int aplic_direct_dying_cpu(unsigned int cpu)
> +static int aplic_direct_cpu_offline(unsigned int cpu)
>  {
>         if (aplic_direct_parent_irq)
>                 disable_percpu_irq(aplic_direct_parent_irq);
> @@ -189,7 +189,7 @@ static int aplic_direct_dying_cpu(unsigned int cpu)
>         return 0;
>  }
>
> -static int aplic_direct_starting_cpu(unsigned int cpu)
> +static int aplic_direct_cpu_online(unsigned int cpu)
>  {
>         if (aplic_direct_parent_irq) {
>                 enable_percpu_irq(aplic_direct_parent_irq,
> @@ -314,9 +314,9 @@ int aplic_direct_setup(struct device *dev, void __iom=
em *regs)
>                          * interrupt on all CPUs
>                          */
>                         cpuhp_setup_state(CPUHP_AP_ONLINE_DYN,
> -                                         "irqchip/riscv/aplic:starting",
> -                                         aplic_direct_starting_cpu,
> -                                         aplic_direct_dying_cpu);
> +                                         "irqchip/riscv/aplic:online",
> +                                         aplic_direct_cpu_online,
> +                                         aplic_direct_cpu_offline);
>                 }
>         }
>
>
> --
> 2.43.0
>
