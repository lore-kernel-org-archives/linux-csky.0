Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796388068;
	b=cA4F1XfOwh9k2uh8Xa5uiczErnVHiUg9EQwAmM9QrQNZagKyqWhACBiC1gQahGlg+gvO
	 bLRpzm0uqjJ9pEU72Gpv0lLWQDSaJ3wOZeI2SIwt+khwYqyvmOI4kVy1s5PutTo+HBE6n
	 SMS9E0cQvTmHWpgIlWgtxNEnZJsEyitvT9x1M71HJCSjjIlLXV5tiwvXj+Zvo7TVviynZ
	 U9Bbl4w9v4syJ5hQ7bgzJZ0LD1EkjBmVqoo811fseT869+CErohxbcZSZcm8j2xuXofsB
	 wynlju1Xxpb3Ufm6MuV+cdF+6LLNzo8k8JTedMV+M6oR81gMSIVTspn3o8Corb9ypyg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796388068;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=5MfehjmdMvEVtctrRL/CR5+rel/vJQxQpe/RfvLLAJM=;
	b=YJXfdfXWetSk2mm+74WaHHj82o16g1HgcmFdaatmAAKJoQwTNB0UTUmTU0XbBNL+qO5C
	 cklOd3vc7VsrD+b8/mXfNkNjen/5REzKMA+asUV0yD40fP5JfV8W/Q0rWQdPkKt6k6gv/
	 zmqB3Lt2RF9DvLMbo79DdD8sbJkLdT0PFDm3bcjnb/hXoY6ho1kVGBSf+rTufgLxCSZaF
	 IJUFjFI0N5Ujl3Qzc2c5708ZypBcZx+wBaMIqKMkvV1RXUGSe2iGB7qxoHOE9N0bzyFEB
	 40BDlVTGh5utQGeFLd62qwuFX+7u92ZFGm/pfoWbjNSCcBSY+H5pxN663wTTzssigOQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=a8AEYKzj;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D78EB606A33C
	for <linux-csky@vger.kernel.org>; Fri,  4 Dec 2026 12:41:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=a8AEYKzj
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A06471F00A18
	for <linux-csky@vger.kernel.org>; Fri,  4 Dec 2026 12:41:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796388068;
	bh=5MfehjmdMvEVtctrRL/CR5+rel/vJQxQpe/RfvLLAJM=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=a8AEYKzjA6l2UQS6IF4O1qQsI7pt8tfTmZrfOhI2cgtYlWnPJRJb5GjkTbgL5cZPE
	 vHmB9+pURkJG7WcqvxYNjX9c7JP8VFS8VQM+wMEYjbPJ4cQRBZj+ARJgCdknL3sZNC
	 tnqYXAWkx+nA4eIIsJFAaX7VYzNbNCynnCx35tjLx8GG2EjPj9AoKazSaUh0rxNtLH
	 fRLy4xcu9OSBssDMaZUHpzpU4Cl03dMvGOdvQeVOKHpHiEYLOeyyaOFRmbxI/UPcd3
	 X3cChoyt1cDMg6AO39C+fzw/5T0Qi9DigtSEq20mOkSR7Db8et1lDJzsSeGW3mW2ed
	 uMxvp3qPIF6GA==
Received: by mail-lj1-f173.google.com with SMTP id 38308e7fff4ca-3afdac6a41eso8411481fa.3
        for <linux-csky@vger.kernel.org>; Fri, 04 Dec 2026 04:41:08 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErEoAnp2bKDZAD12pY8je2U91PLyuvYht4R5RfUeFAXQP2LzddfkovNAIwKnM3Dp/TIwp1w8Oy74sA+Z@vger.kernel.org
X-Gm-Message-State: APuU4Z/gUIiAHvx4jXY8anfenHJiQNvSMHGQOXEAK8uPrBbk3gJ0wuDt
	l9uRRLHKQ9RkLVl2tqDltQSQ6TtBchWuIA/AlziJPSa1pLtg1GvzXpuUJT3OMOFf94MpRYPmBOU
	9AMDbfiTKIyQAPU1m53OzelX7vHOn3fQ=
X-Received: by 2002:a05:6512:3d0d:b0:5c0:3996:4cef with SMTP id
 2adb3069b0e04-5c38615b2c6mr481253e87.19.1796388066847; Fri, 04 Dec 2026
 04:41:06 -0800 (PST)
X-Mailing-List: linux-csky@vger.kernel.org
List-Id: <linux-csky.vger.kernel.org>
List-Post: <mailto:linux-csky@vger.kernel.org>
List-Help: <mailto:linux-csky+help@vger.kernel.org>
List-Subscribe: <mailto:linux-csky+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-csky+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-csky+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261204-fix-cpuhp-state-names-v1-0-32e62361ce1d@csail.mit.edu> <20261204-fix-cpuhp-state-names-v1-10-32e62361ce1d@csail.mit.edu>
In-Reply-To: <20261204-fix-cpuhp-state-names-v1-10-32e62361ce1d@csail.mit.edu>
From: "Rafael J. Wysocki (Intel)" <rafael@kernel.org>
Date: Fri, 4 Dec 2026 13:40:54 +0100
X-Gmail-Original-Message-ID: <CAJZ5v0hJbs852_Bpz=kQAxQCG7kgZ-sOHGGadTXZYrE1fx7cWQ@mail.gmail.com>
X-Gm-Features: Aa3M54pgWOtQQ21c-GgqHLx8BNK6iSc_JwycCWEEaT_jh45R3qjBln2cKvpTcAg
Message-ID: <CAJZ5v0hJbs852_Bpz=kQAxQCG7kgZ-sOHGGadTXZYrE1fx7cWQ@mail.gmail.com>
Subject: Re: [PATCH 10/14] powercap/dtpm_cpu, hotplug: Update name & callback
 to match the hotplug state
To: "Srivatsa S. Bhat (Microsoft)" <srivatsa@csail.mit.edu>
Cc: Jassi Brar <jassisinghbrar@gmail.com>, Michal Simek <michal.simek@amd.com>, 
	Saeed Nowshadi <saeed.nowshadi@amd.com>, Tanmay Shah <tanmay.shah@amd.com>, 
	Tejas Patel <tejas.patel@xilinx.com>, Rajan Vaja <rajan.vaja@xilinx.com>, 
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
	Abhyuday Godhasara <abhyuday.godhasara@xilinx.com>, Paul Walmsley <pjw@kernel.org>, 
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
	Christian Loehle <christian.loehle@arm.com>, Anup Patel <anup@brainfault.org>, 
	Atish Patra <atishp@rivosinc.com>, Suzuki K Poulose <suzuki.poulose@arm.com>, 
	Mike Leach <mike.leach@arm.com>, James Clark <james.clark@linaro.org>, Leo Yan <leo.yan@arm.com>, 
	Alexander Shishkin <alexander.shishkin@linux.intel.com>, Yeoreum Yun <yeoreum.yun@arm.com>, 
	Radu Rendec <radu@rendec.net>, =?UTF-8?B?QmrDtnJuIFTDtnBlbA==?= <bjorn@rivosinc.com>, 
	Lee Jones <lee@kernel.org>, Pavel Machek <pavel@kernel.org>, 
	Griffin Kroah-Hartman <griffin@kroah.com>, Lukasz Luba <lukasz.luba@arm.com>, 
	Jens Wiklander <jenswi@kernel.org>, Sumit Garg <sumit.garg@kernel.org>, 
	Etienne Carriere <etienne.carriere@linaro.org>, Andrew Morton <akpm@linux-foundation.org>, 
	Zqiang <qiang.zhang@windriver.com>, Peter Zijlstra <peterz@infradead.org>, 
	Ingo Molnar <mingo@redhat.com>, Arnaldo Carvalho de Melo <acme@kernel.org>, Namhyung Kim <namhyung@kernel.org>, 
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

On Thu, Dec 3, 2026 at 8:20=E2=80=AFPM Srivatsa S. Bhat (Microsoft)
<srivatsa@csail.mit.edu> wrote:
>
> The powercap dtpm_cpu driver registers a CPU hotplug teardown callback
> at CPUHP_AP_DTPM_CPU_DEAD, but names the state "dtpm_cpu:offline". This
> is misleading because the 'offline' suffix denotes the (teardown-only
> state within the) ONLINE section, and not the PREPARE section where this
> callback actually runs.
>
> Rename it to "dtpm_cpu:dead", following the naming convention documented
> in Documentation/core-api/cpu_hotplug.rst.
>
> Also, rename the registered CPU hotplug teardown callback to match the
> state that it is associated with.
>
> No functional change intended,

So Fixes: is not applicable AFAICS.

> except for the update to the name string,
> which gets reflected in sysfs output and instrumentation.
>
> Fixes: 4570ddda4338 ("powercap/drivers/dtpm: Encapsulate even more the co=
de")
> Signed-off-by: Srivatsa S. Bhat (Microsoft) <srivatsa@csail.mit.edu>
> ---
>  drivers/powercap/dtpm_cpu.c | 6 +++---
>  1 file changed, 3 insertions(+), 3 deletions(-)
>
> diff --git a/drivers/powercap/dtpm_cpu.c b/drivers/powercap/dtpm_cpu.c
> index 21355db6419d..39dd07bf0380 100644
> --- a/drivers/powercap/dtpm_cpu.c
> +++ b/drivers/powercap/dtpm_cpu.c
> @@ -167,7 +167,7 @@ static struct dtpm_ops dtpm_ops =3D {
>         .release         =3D pd_release,
>  };
>
> -static int cpuhp_dtpm_cpu_offline(unsigned int cpu)
> +static int cpuhp_dtpm_cpu_dead(unsigned int cpu)
>  {
>         struct dtpm_cpu *dtpm_cpu;
>
> @@ -292,8 +292,8 @@ static int dtpm_cpu_init(void)
>          * callbacks at different moments when the CPU online mask is
>          * consistent with the power numbers we want to update.
>          */
> -       ret =3D cpuhp_setup_state(CPUHP_AP_DTPM_CPU_DEAD, "dtpm_cpu:offli=
ne",
> -                               NULL, cpuhp_dtpm_cpu_offline);
> +       ret =3D cpuhp_setup_state(CPUHP_AP_DTPM_CPU_DEAD, "dtpm_cpu:dead"=
,
> +                               NULL, cpuhp_dtpm_cpu_dead);
>         if (ret < 0)
>                 return ret;
>
>
> --
> 2.43.0
>
