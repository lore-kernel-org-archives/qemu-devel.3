Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0BC35606A322
	for <qemu-devel@archiver.kernel.org>; Sat,  5 Dec 2026 10:30:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=CGITXPRJ;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=bZpYuYIq
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xZn1W-0001ey-KU; Sat, 05 Dec 2026 05:29:46 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.barboza@oss.qualcomm.com>)
 id 1xZn1U-0001eF-T9
 for qemu-devel@nongnu.org; Sat, 05 Dec 2026 05:29:44 -0500
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.barboza@oss.qualcomm.com>)
 id 1xZn1S-00072I-Qi
 for qemu-devel@nongnu.org; Sat, 05 Dec 2026 05:29:44 -0500
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B5967f93762478
 for <qemu-devel@nongnu.org>; Sat, 5 Dec 2026 10:29:40 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 FCVOfrnG/eF4rSATZMNuU3rF8VzEZcD2JUvTvQeGr/I=; b=CGITXPRJ5UoMzhrw
 ihE5/y0oUbZVRgX/MeShnyNKoRYm7EuG9FZ/H1cFyZP1GOAOisOcV2nCNlpVhkZS
 Z8UuqAV8PAUYKvErFkAgIN4TqrPNE8B7hV6WFHZgmszEGh80bTvdDpPM4N4Y2G7J
 YEFLzopsDOINTiOmTvn1rs7QzxnqptVjJZmrviaWvi4c1TS6HMsjS/HuAYOx1poR
 /lYCgXvrwfETM7xQDwmopbL+GC9bPToZydAMjP88EDEgDP+CAo0q7OwV4zhDCH+u
 AOEkiYYeo6SuqpBQpNqyAr2I8j+JU+sB/6ybKG4iLxfzLT7Ff72fNtT4ck8uk0Aa
 vENd8g==
Received: from mail-dl1-f69.google.com (mail-dl1-f69.google.com [74.125.82.69])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jcbshgmb8-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-devel@nongnu.org>; Sat, 05 Dec 2026 10:29:39 +0000 (GMT)
Received: by mail-dl1-f69.google.com with SMTP id
 a92af1059eb24-139b62317d0so5773123c88.0
 for <qemu-devel@nongnu.org>; Sat, 05 Dec 2026 02:29:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796466579; x=1797071379; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=FCVOfrnG/eF4rSATZMNuU3rF8VzEZcD2JUvTvQeGr/I=;
 b=bZpYuYIqrv8SfubW4volTFgjHt/p8F4XyTBlxDHMkBJBa+wYVYoqmMHcvhUX/4K6Z/
 JdQUrn+9ohi7Epeq1xNVhjWAOfs3dOV/J+/Wb+fNecSVfFZAMU/HUr41HHabDJJjpqUp
 ZWsbWEc+2+2DWpX72SexepKXXzNjjeeIUTGjPrQnYEnkerA02GnCT/5NqGygyHqlEPWJ
 9bYH+RD3V9ICVwP85PefFolidTVv3sKcXukPgbhJuul0eAA3Th7CoaOo6GWnuoG6wVzY
 OarqaYHXg9H9SuisBgjIstZ90c4zb2tozMD2GH/NzR1aUrd5x4ZQjmoBpXNBFSe2uOCC
 zrDA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796466579; x=1797071379;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=FCVOfrnG/eF4rSATZMNuU3rF8VzEZcD2JUvTvQeGr/I=;
 b=VKUlO10efvjPGKJ1xaaB39e9rjQLNjnYYlWZ2wGO28mka2LNRbwi6hfwGHTSpXefDR
 UGz1P76uB7vTmEeuBVUS+2Ey3AEYAiwmZxw6EYqnScEN2qFQtNJw6GH925CItFP2YFOg
 keGy504WuKPOljxiQQazITH11Rloz9FA0to52ie+ZAWcB3by7vTdSxwlJ9WxMBIcd1zU
 goiFDaq/Y8mDqq79uwp3CHA/C/179dCvET3GF4/CG3zELoWdaXtFJAKRAHymvS6VwHwe
 fHOV9IL+GYGwgGvbshTQ55qNv22V3ibdsjkIDpX/xejnWP8F1fPD3ITKqZ3c6pI19Jcz
 5M2g==
X-Forwarded-Encrypted: i=1;
 AL+hErGlcZtpL0gRtMyS/IYmvM3UecDc8g1jhjrj/ytpJNrIgLCI5VRkXGe0fjpmZGRLejPsvsE3m9Yf6xGT@nongnu.org
X-Gm-Message-State: APuU4Z/sWWS67Iejj02ihlS/KUgq7FXTRNOgK2lcsIgn+hlbIX+b556R
 n6rvAiM/tPjnqdeGopr0IzD6ZwzhvZwIEdVgW4Hvr7XCd1qZmyNXMQWNcDuOHPGhYpi//X+kcGj
 spaJaLmMFwn+nkDh2IN2HsmSk9idqIVCW9aT22EYl2gp81/qLKz9c3dUtbw==
X-Gm-Gg: AZFdTZe0EHDj5sacZox/Q5zLTWue2Xb/EZWC2QYE/UxhmCajT9ielctBJCVxto39CXw
 6sT29oZrRbWJ03FWk2F46kXJcpZNew7hduPqJtcUwkrkMAOLOGKB0EghN5UpcF+gPJu+y6w8qW5
 9Or8R2nKDAdVBgJExOCAjn5jKnNpFZAMggG4SpOcYLNc5MmBW/hpkTr18NAWNwwnBO7cXdNLAuD
 kugGPpQkisA9oOqRAHksR4JFCAW9XAdGmn3Wxklhajy5mrUepoErDa8IQpKD8D51aWic0m3jW1x
 yEm4z6/QDFXECqpE+5CdD/EA5IPPU+TvykULj4lzeAmXmRlExGZiDBg6jhEmQxNZuAEA+pX+83M
 VZLJxdvwOMvoYDaTygmXy7aFDEH6wwl7ToulRe6YzXFw/h7Ck3xpIF4Shp2F4yuzSaCEG9/Rxbx
 7bKeX1eUI=
X-Received: by 2002:a05:701a:cc95:20b0:1b5:b713:5863 with SMTP id
 a92af1059eb24-1b5d70f9515mr4372766c88.20.1796466579236; 
 Sat, 05 Dec 2026 02:29:39 -0800 (PST)
X-Received: by 2002:a05:701a:cc95:20b0:1b5:b713:5863 with SMTP id
 a92af1059eb24-1b5d70f9515mr4372754c88.20.1796466578725; 
 Sat, 05 Dec 2026 02:29:38 -0800 (PST)
Received: from [192.168.68.101] ([179.133.98.224])
 by smtp.gmail.com with ESMTPSA id
 a92af1059eb24-1b5d6455949sm15641004c88.9.2026.12.05.02.29.37
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Sat, 05 Dec 2026 02:29:38 -0800 (PST)
Message-ID: <aae34534-1070-44ad-a42d-1e9436cd4320@oss.qualcomm.com>
Date: Sat, 5 Dec 2026 07:29:35 -0300
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: tests/tcg/riscv local failures
To: Richard Henderson <richard.henderson@linaro.org>,
 QEMU <qemu-devel@nongnu.org>
Cc: "open list:RISC-V TCG target" <qemu-riscv@nongnu.org>,
 Alistair Francis <alistair.francis@wdc.com>
References: <1840da85-ef99-41b7-9b9e-7bb95339596e@linaro.org>
From: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>
Content-Language: en-US
In-Reply-To: <1840da85-ef99-41b7-9b9e-7bb95339596e@linaro.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA1MDA0MSBTYWx0ZWRfX1Gs/Z6RunpMt
 8mEtHFiZFNDAv1sMp9sna246WVzg4YHyxLCC7xgeFQPRxPMDk2tNYZGLmfZ3ATJCfRL2OJHcQ+i
 ePlFa0i6TNvxw0277cb2ad39zml/QcA=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA1MDA0MSBTYWx0ZWRfX9/n+WeqejAkq
 DCPMTKKiF9FAAiQ+FqY78joghjgMceW8f1JK4lGEQSwXSKe0kmNZ4+qEyL1IW/Ks4JbDxzPP62k
 xWAPhl+OpK3XWQm3DqoTh5rilLIv07tGLhWD0bnxC+LHsYukCsRce7DKjg/Vu0heVhxV1LoEIa/
 sUa0gUN3mU7gHaJsyWMZpJ+M1U7Lr1HvjprJoCix8NR+Ju6d3L8jWPRAwZaxOzygUhui/vYLNAI
 8j0NJ/IOMoqOeo/f4FzkdWtmPmqD6TF214fyVyM1p/gnF74aUUnwrMZAo5vay37aOTT/xFl8Tqg
 IeIWIs3LJ4Z30iJw8ZJSP5cemBW2ZFJxGTV8pZBmurkdRsNiPfAtC4J8quJKbyIaVO4SC8oUT7k
 pdlWAeUZIHuOEI9DqxG+dGrlh+v4jPK+FXiwN8Ei+xsBHljjyr794wd1VhFtET6Ypt/+I0rwhI4
 Qck8CuQrbpHMB66sDIg==
X-Authority-Analysis: v=2.4 cv=ONiyTiaB c=1 sm=1 tr=0 ts=6b13e793 cx=c_pps
 a=kVLUcbK0zfr7ocalXnG1qA==:117 a=MQ8T2A7RkUMw5vfm3Gk7XQ==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=p0WdMEafAAAA:8 a=3B0B8Kx22IU9yV9tNikA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=vr4QvYf-bLy2KjpDp97w:22
X-Proofpoint-ORIG-GUID: iIuzNDKjBsp_yj9vaTTbTnZpGOc9-gMS
X-Proofpoint-GUID: iIuzNDKjBsp_yj9vaTTbTnZpGOc9-gMS
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-05_03,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 spamscore=0 suspectscore=0 lowpriorityscore=0 phishscore=0
 impostorscore=0 adultscore=0 clxscore=1015 bulkscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612050041
Received-SPF: pass client-ip=205.220.168.131;
 envelope-from=daniel.barboza@oss.qualcomm.com; helo=mx0a-0031df01.pphosted.com
X-Spam_score_int: -27
X-Spam_score: -2.8
X-Spam_bar: --
X-Spam_report: (-2.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
X-Spam_action: no action
X-BeenThere: qemu-devel@nongnu.org
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: qemu development <qemu-devel.nongnu.org>
List-Archive: <https://lists.nongnu.org/archive/html/qemu-devel>
List-Post: <mailto:qemu-devel@nongnu.org>
List-Help: <mailto:qemu-devel-request@nongnu.org?subject=help>
List-Subscribe: <https://lists.nongnu.org/mailman/listinfo/qemu-devel>,
 <mailto:qemu-devel-request@nongnu.org?subject=subscribe>
Sender: qemu-devel-bounces+qemu-devel=archiver.kernel.org@nongnu.org
X-Spam-Status: No, score=-12.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Richard!

On 12/4/2026 10:16 PM, Richard Henderson wrote:
> These are
> 
> https://gitlab.com/qemu-project/qemu/-/work_items/4473
> https://gitlab.com/qemu-project/qemu/-/work_items/4474
> 
> which have not been failing in CI but do fail locally using the host cross-compiler: gcc version 15.2.0 (Ubuntu 15.2.0-16ubuntu1)
> 
>> 2465/2918 tcg+tcg-riscv64-linux-user - qemu:riscv64-linux-user-test-aes                                               FAIL             0.27s   killed by signal 4 SIGILL
>> 2467/2918 tcg+tcg-riscv64-linux-user - qemu:riscv64-linux-user-test-fcvtmod                                           FAIL             0.25s   killed by signal 4 SIGILL

I don't see them happening in my env.  Both work with the following cross-gcc:

$ riscv64-linux-gnu-gcc --version
riscv64-linux-gnu-gcc (Ubuntu 13.3.0-6ubuntu2~24.04.1) 13.3.0

I checked the files and nothing jumps out as wrong (i.e. opcode changes) that might
justify the SIGILL.

My hypothesis here is that the version difference might explain the behavior.  In a
quick internet search I read that glibc is now targeting RVA23 and the linker might
be enabling stuff by default (e.g. RVV).  If the binary ends up including vector
instructions and the test CPU does not include RVV that explains the SIGILL.  RVV
here is just an example - can be any other RVA23 extension that -cpu rv64 doesn't
have.

Can you try changing the tests cpus to 'max' and see if it solves the problem?  If
that fixes it then if you could change that to '-cpu max' in upstream that would be
great - it's a matter of time until other host CCs will start failing this way.

If that doesn't fix the tests then I'm wrong :) and at that point I suggest disabling
the tests for now.


Cheers,
Daniel


> 
> Any chance we can fix or disable these before release?
> 
> 
> r~


