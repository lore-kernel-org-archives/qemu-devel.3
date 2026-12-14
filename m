Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E67CD606A31D
	for <qemu-devel@archiver.kernel.org>; Mon, 14 Dec 2026 16:16:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=A5gEjB4p;
	dkim=pass (2048-bit key, unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=busmK+vc
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xd8iS-0006YN-75; Mon, 14 Dec 2026 11:15:56 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@oss.qualcomm.com>)
 id 1xd8iQ-0006VG-Qk
 for qemu-devel@nongnu.org; Mon, 14 Dec 2026 11:15:54 -0500
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@oss.qualcomm.com>)
 id 1xd8iO-0002VT-Op
 for qemu-devel@nongnu.org; Mon, 14 Dec 2026 11:15:54 -0500
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BEGBPoM3451158
 for <qemu-devel@nongnu.org>; Mon, 14 Dec 2026 16:15:50 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 TQ9VvOyjgjjSWQvoYZG1X83EnrhFTwuszAm15V8By+E=; b=A5gEjB4pPk5CTcF9
 Ms9IdvomITL4QYuIMT/Wgk27WfZwkpnldZxaygfvcgUkmZMBy3czScW61MToiWft
 1Ml/lLgfV/V3bWFxhhOLIhcezNfUpzyKIbOnrHSHD+jJrrqHyur8Wv8EimYH2n4e
 O1QV2SAg6CnG1VL1vxvpUNyBIEKydvmByW2dKa5aUYTSWW6rD8gfeuD8DexaiaIM
 6uvJ94woxqeTuDkcWeJEdveLIOws6IbYti+m6+iPUyBaLAnUK/CnqQgagv2aEzUC
 Z5hDz0UCJfQk+BFnRKYTpBDGXPOMWuZcgO/YlrD2wPzAQKBncxV+aF+j09iHrz79
 /KdDVg==
Received: from mail-ua1-f72.google.com (mail-ua1-f72.google.com
 [209.85.222.72])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjgtfgvxx-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-devel@nongnu.org>; Mon, 14 Dec 2026 16:15:49 +0000 (GMT)
Received: by mail-ua1-f72.google.com with SMTP id
 a1e0cc1a2514c-9a137c61bccso450178241.1
 for <qemu-devel@nongnu.org>; Mon, 14 Dec 2026 08:15:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797264949; x=1797869749; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:from:references
 :cc:to:content-language:subject:user-agent:mime-version:date
 :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=TQ9VvOyjgjjSWQvoYZG1X83EnrhFTwuszAm15V8By+E=;
 b=busmK+vcVKUqcI3Sby5ZjhPCxMjR6yC5JWQTLnjWmBTR8+tfrjMvdA1gSaL+oDWnq3
 OZYlfFXqU7fMSAiVFOg8oB1DlFWwqtqbUGXEwgWQhuu6S7wVov3rdZBd/4lxAZvSUuJM
 sDGDkybI4aTvxCuITMxaPRp4sPnuaSHKivr6G8tDod7q/ByL5hlNz0M44RECpE3JQPmr
 25fJXJ/4XNK+ZjdHkHlIC4qjN7lWUjFufebkCvPmfjLaTy1UwYwUpYUXik6LN6z8Cux6
 ivSW6vIZIFK1oPfXCeN3DHUuxiX1rMgthdIadY5oPp3iXaICKmFk/LFqkW+LH3Mv+I/B
 D41w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797264949; x=1797869749;
 h=content-transfer-encoding:content-type:in-reply-to:from:references
 :cc:to:content-language:subject:user-agent:mime-version:date
 :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=TQ9VvOyjgjjSWQvoYZG1X83EnrhFTwuszAm15V8By+E=;
 b=Xb89i6k873PgWDXQnOOCW9vQuqiT04hZR2iw/rI+40vZHXgriMZR0rqL7jJJpXdMMt
 WICbbfTZTSelV89pn4Esp+kmCG3Z/nta5l2Ivcuu9AWcTGky7GOhCnc3JB/FTZrXwUvN
 ZdFe43A1D16XshaQTC9gd12kvzk30dlaAhQZeDa7DHbclSAcvXBvaHyNwS9wmKz+AMOy
 gW7rvJGHubnB4EGt1mrQHKjJYJaIxGYNO+znSFfV1fTuf/g0OQV6NAWa1dVbsuid5yWV
 hMxZ2YfRMTv3HHRtnVbXfuZdcsR6k4QTnPRs/3WMtOfi6PsHEM/8rBT3vYibu4dd4BDg
 7/vA==
X-Forwarded-Encrypted: i=1;
 AL+hErGBfXobuouz0MpKAr2Nm2J6PE7pmZ/x8Y5OiqgONjTpb3ccEzNUhcueb4CT4cCMacHapl4Wgz3XNU9v@nongnu.org
X-Gm-Message-State: AB4q+uHPPsja22SlUvMA9haAcnb2W5vLCY2FBcvm9SMBdXrhYi8iDHsr
 bpbAadvjb9ayTK/brc+IC+cxCP/jtnctnWsRhps5H8x421nsRcFvms4+Y8G+HTpDdCM2Th6TGUU
 tQXcjDSy98CvaYbCriYcwnprAtEjXsYASHQ+WR2e1ISv1qxeYTXZ4MNEUJg==
X-Gm-Gg: AZFdTZeTnsUdXbo1GELu00q0JJLdjLmbtivom6GOpuGDPR5NkQEM8ClCSSrhXBT1ZWC
 Cb4C81LQmH/kfKlDzFOFiJLmDRCo2YzZIcSTgUJ2DFEYDzrgAznfc9eKNhuBWomqFBjtpbnQGPZ
 JY+CaG/9o9X1Z/z5mKOwNKjwzPBV0PmSqtwoMEnAsGMMVsZ4hS3cwdQfPWt5HYSDrWNyHFg8g3z
 7FEfR/Pl2lJK+Sr+8NaaGKUDNWMt5fqxOjkTEoM7E2f9Qw/yaxOGj8vltbWeC9vaIoNRtW+SioR
 GvQfdifxMdlpwFFcbwrnP7JWdvAX4B4d7iMDRXvsNye8jZ51TIJot4IaJlVmL6amLC+k9mTlzjD
 OeVD35fW+pYKIdqgjnnxKKyVYRZjKKE7H/XkGkwUXNKojndqbfKcguvJKldTSwIxS3qwMwoijrH
 AZ4Vu9uS1/GlfzGm5DUw==
X-Received: by 2002:a05:6102:580a:b0:7cc:118e:7bfe with SMTP id
 ada2fe7eead31-7db8e1a43c0mr3299159137.19.1797264949164; 
 Mon, 14 Dec 2026 08:15:49 -0800 (PST)
X-Received: by 2002:a05:6102:580a:b0:7cc:118e:7bfe with SMTP id
 ada2fe7eead31-7db8e1a43c0mr3299156137.19.1797264948720; 
 Mon, 14 Dec 2026 08:15:48 -0800 (PST)
Received: from [192.168.69.207] (pmd666.hd.free.fr. [82.67.153.177])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bd89790912sm9385595e9.7.2026.12.14.08.15.46
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Mon, 14 Dec 2026 08:15:48 -0800 (PST)
Message-ID: <3e5022c2-d7a5-40fd-be0a-84148641ce8e@oss.qualcomm.com>
Date: Mon, 14 Dec 2026 17:15:46 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v5 0/9] AI Agent Skills for QEMU
Content-Language: en-US
To: =?UTF-8?Q?Alex_Benn=C3=A9e?= <alex.bennee@linaro.org>,
 qemu-devel@nongnu.org
Cc: Cleber Rosa <crosa@redhat.com>,
 Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>,
 John Snow <jsnow@redhat.com>
References: <20261214155655.1750115-1-alex.bennee@linaro.org>
From: =?UTF-8?Q?Philippe_Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>
In-Reply-To: <20261214155655.1750115-1-alex.bennee@linaro.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Proofpoint-GUID: Zirf5z3Z5VmR4_pJxrIWef_0BsUK37OP
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA2NCBTYWx0ZWRfX3f+Zaonu4omR
 RHo5rdMYjmcFw2TuDhuJOeSwslrYaY0QA4U3aHQCel3A4B8cysk7H6HSO7gSwmKL0r8P6vkLrso
 ahYDt1ReLaX9UszM+6WtIqVMJP3yUrVTN9XSdmpmqG02bhaJV8SLpLNLlbaLvzuzbpX8gIuxmDG
 ZoHpSisuJn4pzbpXKcV1PQ1auf9XLH68xfBfsNq44T8V4AYTruQUzARuR7vx9qfIcrsifBe6/LG
 He1N9sqqOujvNA4v+uDLRvnOjzgkyP4WMJob2NGI76mYszPFOdzA/KyRTAU5V3s8UHkX8oUkiLj
 gYo2GrUZssuqOcjcHS5dqILqlVhcPRbubI6S48rznSzWaQzjjkBwhqtAPy9SwhDJUcgQIh+9dwZ
 zr2jQXytUiZq5Vl0mQcnqog9ZFW1e/Mbs0s1LH+9RdAdGrpozDH49vOzZQqkOFj7tkR3iI4chJn
 pafQjks9NLcR/lpbNIQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA2NCBTYWx0ZWRfXwo/bgbOXLXpM
 QPgwRICgBrgRlA9QwIq6dxbNN2nJGWaqaHfTzSwsGmNRrE5SmnmgBl1r7OkmXF75J/nutPqY6LC
 MoG9wPw3rfY2l7EZJu+SF5tFp/aCBXc=
X-Authority-Analysis: v=2.4 cv=e+GT2qp/ c=1 sm=1 tr=0 ts=6b201636 cx=c_pps
 a=ULNsgckmlI/WJG3HAyAuOQ==:117 a=nz36NW0qrpeEijYxj/H2Ew==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=M51BFTxLslgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=VaO7pmNKbO7CXwg9_acA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=1WsBpfsz9X-RYQiigVTh:22
X-Proofpoint-ORIG-GUID: Zirf5z3Z5VmR4_pJxrIWef_0BsUK37OP
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_04,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 suspectscore=0 priorityscore=1501 phishscore=0 malwarescore=0
 bulkscore=0 adultscore=0 lowpriorityscore=0 clxscore=1015 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612140064
Received-SPF: pass client-ip=205.220.180.131;
 envelope-from=philmd@oss.qualcomm.com; helo=mx0b-0031df01.pphosted.com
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
X-Spam-Status: No, score=-7.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Alex,

On 14/12/26 16:56, Alex BennÃ©e wrote:
> There have been a fair number of changes since I posted the last
> version. Firstly I dropped the mail thread skill because the agents
> are perfectly capable of finding threads without guidance.
> 
> In fact for a lot of the skills its getting marginal if they help. I
> have added a bunch of evals to each skill and the results on some of
> them are attached to the commits and at least for those there are some
> gains to be made.
> 
> The skill that sees the most use and has seen the most change in the
> issue triage helper. I've recently asked it to be better at checking
> for dupes which has identified a number of related issues during
> triage. This is especially helpful for confidential issues as the
> submitter usually can't see anything else. See the revision comments
> bellow the --- for more details.
> 
> One other thing that has been asked for is guiding agents to avoid
> inventing their own test harnesses.

These are your skills tuned to your taste. Skills evolve quickly.
This might sound an opinionated comment, I don't think they belong
to the main repository. I'd even remove .agents/skills/qemu-codebase/,
I don't want to waste my uses context, I'm asking for audit in specific
files and I know their path. Maybe each one can share their personal
skills repo so developers can copy/adapt them, but we shouldn't enforce
that way.

> Alex Bennée (9):
>    docs/devel: fix the escaping in the llm-usage docs
>    scripts/expand-macro.py: helper script exploding macros
>    .agents/skills: add qemu-code-explorer skill

Don't apply to my use cases, not my workflow.

>    .agents/skills: add qemu-build skill

Don't apply to my use cases, not my workflow.

>    .agents/skills: add qemu-testing skill

Don't apply to my use cases, not my workflow.

>    .agents/skills: add qemu-code-reviewer skill

Don't apply to my use cases, not my workflow.

>    .agents/skills: add qemu-issue-helper skill

Don't apply to my use cases, not my workflow.

>    .agents/skills: add qemu-issue-triage agent skill

Overloading skills with something only 3 persons on Earth
will use.

>    MAINTAINERS: add a section for AI agents

I'm not in favor of this series, sorry.

