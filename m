Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.43
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796817798;
	b=v0zgk45z48K5SDLEPEYJ4Iskl9uJpW0zkXLpXO6iYhBdCIGd/wttVXk6mo3V32pJNLGt
	 8iMpW4fxY0cv11+RRRSMhk8sge4xtJ0DBvNQLoMOJO/87xvDiFpMeWYVhzPcLZ77pvvFT
	 b7ywEYkOR+eU2GnqMmP12uEUOdOmcoqws5mH6j40xx5DhpNGr2rBE/i2vjyLnbIMYxoIS
	 pUSPQFu69PLBsIqClZOfZd9BFYVaaXSSo0u3Hs/m05Fzj5ptCp0ZtxDKbYTRNJEJRvqM8
	 faEHemPgiGQoAJHpFx/YvSEHcELEv9d0tdkCICpBAHE92djqDX+RwvtIqvPRfUGU3qg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796817798;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=FuxwrNYseE6WnpG8LmE+k6iJ3yOwFv9G/K1sgapH4OU=;
	b=t5Fdb5aU92zzqxVYNAD4Ofxz/A5D5iWUmiCrxh07BKPwJkEfpI23GGdRMSIHFTLc2wra
	 9Mg9ccEPC5R5j+702gBVku/OaevSTtXbbnvMJnNDd9S5oPS803w2ld6MvkkqtbvfNO7ud
	 spd3UaYGUdNXl5rhbCfx+50/lM0pmzIYftZHzZFSv7GQNJKyyk8/62DeaF/Zv+KSgQ5mR
	 aNSYJ0chlJBwgR5unm9Cr8d4e0uXENSFfLoBovSmiuDJlZChfxXLri3N34Zw0y3VwXCK+
	 7UmfGaT1KhZqXc8FayuQO8cKsO0/pgJq87tjkjASWPDV2WP9c8hh6C/90xgTcKxAFhw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=brainfault.org;
	spf=none smtp.mailfrom=brainfault.org;
	dkim=pass header.d=brainfault.org header.i=@brainfault.org header.a=rsa-sha256 header.s=google header.b="Pt/g2EUM";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.43
Received: from mail-ed1-f43.google.com (mail-ed1-f43.google.com [209.85.208.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D78DD606A33B
	for <linux-csky@vger.kernel.org>; Wed,  9 Dec 2026 12:03:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D78DD606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=brainfault.org
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=brainfault.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=brainfault.org header.i=@brainfault.org header.a=rsa-sha256 header.s=google header.b=Pt/g2EUM
Received: by mail-ed1-f43.google.com with SMTP id 4fb4d7f45d1cf-6b8786bb305so952947a12.0
        for <linux-csky@vger.kernel.org>; Wed, 09 Dec 2026 04:03:17 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796817796; cv=none;
        d=google.com; s=arc-20260327;
        b=cnQFFwMzM33MN2hYz6LhvBUnItqLqV+eNMj8uRoOkfaBSmlymZ8oifc7pvt/15af/g
         wgp5L+TzOu1BZAgEUceLfOCTZD+fcsX8EBIAR9mJ2Sw7ElPOYHXFikRxtCuQwr0n0wyQ
         16EOOlbhG2ori22X8o7iUjXJBMcng/aWM1uVac1lESa5ITtBjdRqpmHKaUdtpouCLURO
         egHOsG4URH4gplTBXveqAKam4vWkYSpIAm23SMh6x9C+aXoR4ffUGXoV24y2ipn9F5qK
         ZVsN1jIzlgdy07LyBJZ4VQlh4bQfXFXf/I7CgnEw1rwPU4QSNl6IWU2kVBbC1SDTDQcK
         yJXA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=FuxwrNYseE6WnpG8LmE+k6iJ3yOwFv9G/K1sgapH4OU=;
        fh=6e3VD5p9qkdmXdEHiQXzmMODP2mnMVqEK86kPMj3QzM=;
        b=dUCPoPYnEiUFIp0ClbdUJPTlUuDXNA0YkXWFTmFQRnQc9gTOYPK6BAiXL5+cmNfcug
         OHRxawQRwcJmAfxTwOKsJKjn59yCj9jyLNvblEmo/+rWELUtywxIY5+bQjTPYhZ2YfRA
         TPMg/7XMDxCkvoMPMAf9Ztf+/s7MmLwPdG8hQALBTKAS8HDJn4GuYDDRkyoGF/QZa4Ho
         Nw/ZdSPBPCu6JfkU58Y5m6YtvxZCSdr0glVQC+GM6vq2veAhV2EdtP+oiQ3Q65efKtTC
         2Q9VliFYmVdcrBorucSEWy73q490zudMlEc64HXLmktpDhJv+37WV8qqGgU2+7GwPHj0
         IMDw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=brainfault.org; s=google; t=1796817796; x=1797422596; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=FuxwrNYseE6WnpG8LmE+k6iJ3yOwFv9G/K1sgapH4OU=;
        b=Pt/g2EUM+CFOoFb5XOCL7KOY2fdI1WUfzIyDxoD2klrUufbkfxMPUWVANtwKsvv1F5
         vPcGhPQKNprkpLPSG7bXBxINwS2a849Gj6IHpqLMDCdEiMdklH2J42dRAaG+1jXIpGSJ
         bjTKssei1kYVgIRQZhYZ7uwt6KtRBJPjOlSdllwwPzF9EPSwTH2/dlZDAejwO2lQgcYP
         Ur42TdwOyvpkYujawsygIVRkYMxcX6kA2nWyA7WPea6CBoanwErpAIQkOzRn2eENUcxU
         +P7AZdlKh6zwtL+lrQGdgW54fNvqJja4U7fHCmO6eJJ1Y8qZ4siv/iSvStmkcPnXnW+C
         WVYQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796817796; x=1797422596;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=FuxwrNYseE6WnpG8LmE+k6iJ3yOwFv9G/K1sgapH4OU=;
        b=KnY0YtBInmZv3rF5iWMNZA83fqPx3nTFlFlD088vMvcwDVcS2mDYRur42cdKbzIdTH
         4Bg8p8bMeCLRAZFr9Xk/C64vrOCZFAJS4/SbrOI05X/IWm/tvc/Wv/RPIHHvuKn+qAaT
         ylch6NpECokZ/urbnJT+WkruHKRjAaKEcXt1ogp5Zt8yikkBoYtic7KCVoNTLF0tgytp
         Qy88O8QmR8BbpEWVSma27QpZHzbYfN5IqDKGA51nNyv41EISDQZ4let7CE7mDK6H371+
         egvXO7lxENeRKfHorMZI/rrNsJL5hmVeiyLElJe9kqmByMyaYebgI7WySTOcLEoHEbxZ
         3KYA==
X-Forwarded-Encrypted: i=1; AL+hErGzMFRVpfbpfXcRO52QGeVbTcuzJWjqeXuRgsqHqdY69wlOz2DRg6h/S9qcUTVt8gcBGH7mlIRXFqY0@vger.kernel.org
X-Gm-Message-State: AB4q+uEIzzqktaydbjJFgdHJiJo2TrkaC4D+VzBfaoK7aHKeyILHJOUW
	YCg8Y57ZtrlhBmZxieQ5zKTHsiw4zLIJdr5O1Ej+N63XqrmnMGmH+PpMGZr1b6Ltt2T3WHaCtxt
	zeiwHUe0iPYEcvm5Q3+pnrdfK35ph/IaenpECEsrkZw==
X-Gm-Gg: AZFdTZc/rquIBO7tZm/HU4n6QOs2KTe3f4etYH3MIQnLBBMo+zMhERYeqvK+QmA3+rb
	ytcznBqP89k8K8kkRMCxYe6fvWyU98sVDfXQTDSKm9XwuEo92ziP3aboUI6XrGsC0SRpWJIjhZ7
	vdpiZKBSOfRTkyGgWuw6M0Nc5ggI9rAvNfSyT45ZkiKY4jTfCQx6XI6pETjTz4NtBt6SZ1oY+vw
	IUJEqj7zhLr9ZNPUkiQMJhvBoVLAgXjVkwkTjPv2PJGHih94QRNdazWb3wyXrmN5ztS27lgeECO
	3tNxEa5VKMZ3ILqUeDIMMtfNv2Dkuzd6KZPtMPcfrLsNU9DLu+pR5HOSMKFepiGdhIi4LgNAjB0
	wqGySnWhkYud0BAmtsqQib7fHEz4Gj5Gvh2DfrBlIBtgEjyGoFH6a4NzBqbJC9+34CoID86WSCC
	lxwIsP7xcIoGSMuHe9eZdY3qpFX9D+WkJGJSh6obm9+Pw8ePnohmWgBg/outNTZVx/rvG7ePDlx
	QJfMXQ=
X-Received: by 2002:a17:907:96a1:b0:c55:93b8:9de5 with SMTP id
 a640c23a62f3a-c55961d3cc0mr182454066b.1.1796817795872; Wed, 09 Dec 2026
 04:03:15 -0800 (PST)
X-Mailing-List: linux-csky@vger.kernel.org
List-Id: <linux-csky.vger.kernel.org>
List-Post: <mailto:linux-csky@vger.kernel.org>
List-Help: <mailto:linux-csky+help@vger.kernel.org>
List-Subscribe: <mailto:linux-csky+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-csky+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-csky+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261208-fix-cpuhp-state-names-v2-0-c358f263e6de@csail.mit.edu> <20261208-fix-cpuhp-state-names-v2-3-c358f263e6de@csail.mit.edu>
In-Reply-To: <20261208-fix-cpuhp-state-names-v2-3-c358f263e6de@csail.mit.edu>
From: Anup Patel <anup@brainfault.org>
Date: Wed, 9 Dec 2026 17:33:00 +0530
X-Gm-Features: Aa3M54q_KFHDejAGFs26CrKYwgUkrBkfpaV9bwrqftCO7l2wKOkIiTdU_f1Vr0o
Message-ID: <CAAhSdy0+dtXG8SW57i1bgv13CMzSZPoQvAu5tdRk6z85Kh8m1A@mail.gmail.com>
Subject: Re: [PATCH v2 03/15] riscv, cpu/hotplug: Update name & callbacks to
 match their hotplug states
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

On Tue, Dec 8, 2026 at 2:00=E2=80=AFPM Srivatsa S. Bhat (Microsoft)
<srivatsa@csail.mit.edu> wrote:
>
> The cpuinfo CPU hotplug callback is registered at CPUHP_AP_ONLINE_DYN,
> but its state name is "riscv/cpuinfo:starting". This is misleading
> because the 'starting' suffix denotes the earlier, interrupts-disabled
> STARTING section, and not the ONLINE section.
>
> Rename it to "riscv/cpuinfo:online", following the naming convention
> documented in Documentation/core-api/cpu_hotplug.rst.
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
>  arch/riscv/kernel/cpu.c | 6 +++---
>  1 file changed, 3 insertions(+), 3 deletions(-)
>
> diff --git a/arch/riscv/kernel/cpu.c b/arch/riscv/kernel/cpu.c
> index af84b97af3a1..2eb4bd346f30 100644
> --- a/arch/riscv/kernel/cpu.c
> +++ b/arch/riscv/kernel/cpu.c
> @@ -192,7 +192,7 @@ unsigned long riscv_cached_mimpid(unsigned int cpu_id=
)
>  }
>  EXPORT_SYMBOL(riscv_cached_mimpid);
>
> -static int riscv_cpuinfo_starting(unsigned int cpu)
> +static int riscv_cpuinfo_cpu_online(unsigned int cpu)
>  {
>         struct riscv_cpuinfo *ci =3D this_cpu_ptr(&riscv_cpuinfo);
>
> @@ -221,8 +221,8 @@ static int __init riscv_cpuinfo_init(void)
>  {
>         int ret;
>
> -       ret =3D cpuhp_setup_state(CPUHP_AP_ONLINE_DYN, "riscv/cpuinfo:sta=
rting",
> -                               riscv_cpuinfo_starting, NULL);
> +       ret =3D cpuhp_setup_state(CPUHP_AP_ONLINE_DYN, "riscv/cpuinfo:onl=
ine",
> +                               riscv_cpuinfo_cpu_online, NULL);
>         if (ret < 0) {
>                 pr_err("cpuinfo: failed to register hotplug callbacks.\n"=
);
>                 return ret;
>
> --
> 2.43.0
>
>
