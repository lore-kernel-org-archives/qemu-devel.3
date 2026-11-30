Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D6168606A325
	for <qemu-devel@archiver.kernel.org>; Mon, 30 Nov 2026 18:29:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=c7h0/WpB;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=McNnSBf+
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xY67T-0002Ov-QW; Mon, 30 Nov 2026 13:28:57 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <brian.cain@oss.qualcomm.com>)
 id 1xY67K-0002M6-SC
 for qemu-devel@nongnu.org; Mon, 30 Nov 2026 13:28:46 -0500
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <brian.cain@oss.qualcomm.com>)
 id 1xY67J-0006Mt-3G
 for qemu-devel@nongnu.org; Mon, 30 Nov 2026 13:28:46 -0500
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6AUHmrXU4130100
 for <qemu-devel@nongnu.org>; Mon, 30 Nov 2026 18:28:44 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 k0CGIDlAugGIc42R/BMnm1W+vIrHRNcpRgsaTHTIPfQ=; b=c7h0/WpBCL1tymG3
 lRSUVb13bJ7/+/ThLBOeVvsOwVtSyG7p/QUnHMkpn1+/BIfUR2CifS1vmhaAp5jE
 f8qLoyRkbXOb7KohzavfO36SCNe/rn06hy8L6I6WtqqurheRoQqJESmWmIM43f5U
 Jo8Anp56lZplznqn3Ry7QZuf5oaqykr4k1Due8b92zJLzHwj+fg9oGsXo+Uwnomp
 v6Wn9MZOTIbr5+XYArBcqaJKep4EZhwdogO6c9KGjgpKT5VpkYpyWW8bczhXk1zV
 v7qU/+KTzAhZHKGSn/dQy9sMGbAhfsd4VTM5YsC/PBcH6XqZsG92v79m7kcPuKCp
 ezwbow==
Received: from mail-dl1-f69.google.com (mail-dl1-f69.google.com [74.125.82.69])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j92qpk6nx-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-devel@nongnu.org>; Mon, 30 Nov 2026 18:28:43 +0000 (GMT)
Received: by mail-dl1-f69.google.com with SMTP id
 a92af1059eb24-154e9d2d94fso269860c88.0
 for <qemu-devel@nongnu.org>; Mon, 30 Nov 2026 10:28:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796063320; x=1796668120; darn=nongnu.org;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=k0CGIDlAugGIc42R/BMnm1W+vIrHRNcpRgsaTHTIPfQ=;
 b=McNnSBf+xS6hvv83H/9KCOZIV/GcN1qmsuw5ijkkTjtjiyk5kcMJoPBDz+slsBHBMs
 MJS9wmTl4vba2x9/YJpK6xjC/H88eGt+1m+qP9P7OP1TO4a9b5G27O1dVckZk97NQYIg
 wn1Dm47uIrbZXd77g5EZ6cAHxKb6R6VYvXd8edjw8vPMEGRcO48cNX/HhLZ+rSD6eSPT
 SgU+ioYf4am38gpJ3S+1rNcY8xn+5NeljGvLoJuREpW34vGOs91dKmfyHTWSrkosJ3dq
 IjJ3dqSZG+CaGJ5oBJv7Xrv8kcKU8TyHcMfsp5l/5hCLVt6vqEc0Krhd6tRoD4yn2XXZ
 Lj+w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796063320; x=1796668120;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=k0CGIDlAugGIc42R/BMnm1W+vIrHRNcpRgsaTHTIPfQ=;
 b=DEOk9JINIKFNbVdDYRA3jxhUBwetuW0Dvn+dASjPACZXFGHVR20lNIUvUXTpo6dOAI
 8rD6j+RhpnKEcCCjcjqSTsili6ZomKcpIMh5kaYcgrXTak0C+PJmHt/l10khDayQ7sQO
 YSgnrbsSoAB3gRT8RFsI/pzXShA/TNtm69XgKRCyFJ8rb3WehBhNAtKKpEV62iMjK+jB
 bMhK/lLFdNaUnOhd9v9Xo7lvcOYWy5lO6g8Pd8sMuPOG4KXeEJKGuBq6F7vRrDcjsmoi
 VpZpk5M7Fe5iP/3ylWVf0gqbD8ObiMpm1Y3d+36pjrngYCKrFaCvIvq0riir0sQ4oXzF
 4B4A==
X-Gm-Message-State: APuU4Z8Fn8Scteg1dyekDxNQsVuo7VCi642vI91cfdqP3nRAmbquMSEi
 Vga2V5A413cFhyWfAbyVFDQai/SNkX4sfYF6VKqebdxipRabXAipbXaeuFTChDSxOIFdHmB8VD6
 xVTuC0JkdAenZBCnuIRCZ0yHjojYuV0sE6U6RfgqPmYImmeUsEISneqNTA0Fg0uuC1A==
X-Gm-Gg: AZFdTZdLSBAuAiiA3PcqkbSgtcOCWbtLtARQN2tPO1J+g4LMkRU/0qM1MwRPJWZm1NT
 tRbOHC8rmzdAnZW5mgMjUYfUzS4sp9IPWCKokYS++iT2YQBkBxKmCCC3z9mpJhGyQKR0Bn94bwt
 HYg0dnLeF8xMjawjZH8py2P2NVh+LomsMJzGVx5b1qDeO6v1J2v/XEjZtuql5VCOGmaAhfHOyEF
 5BNVFnW9IzMi284lhwN87uKf3UqOkEiGQrEPUpl28FKDhxUt/eIFaZl9UXHDmmc80Q2D3hBPMFW
 ZXTrJgQuCq8AfazCX2YFxf6pMj12TiQLfJJvPen8ry6uXnAAJZmWxTounxr/hcbFNDJ9WQdTcl6
 JyiGKfTou0fLwtzZDTLDDo1jVAlyywqa2NfqXgmgIEenZhlcXvKFj1ZkjnK618JdDhQzD5cTq6X
 EbGl/VmQwb62vOAxQHuSro
X-Received: by 2002:a05:701a:cc90:20b0:1b5:888a:a1a7 with SMTP id
 a92af1059eb24-1b5888aa2d6mr18213090c88.19.1796063319681; 
 Mon, 30 Nov 2026 10:28:39 -0800 (PST)
X-Received: by 2002:a05:701a:cc90:20b0:1b5:888a:a1a7 with SMTP id
 a92af1059eb24-1b5888aa2d6mr18213060c88.19.1796063319005; 
 Mon, 30 Nov 2026 10:28:39 -0800 (PST)
Received: from hu-bcain-lv.qualcomm.com (Global_NAT1.qualcomm.com.
 [129.46.96.20]) by smtp.gmail.com with ESMTPSA id
 a92af1059eb24-1b55684c85fsm121343818c88.14.2026.11.30.10.28.37
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 30 Nov 2026 10:28:37 -0800 (PST)
From: Brian Cain <brian.cain@oss.qualcomm.com>
To: qemu-devel@nongnu.org, richard.henderson@linaro.org,
 peter.maydell@linaro.org
Cc: brian.cain@oss.qualcomm.com, Marco Liebel <marco.liebel@oss.qualcomm.com>, 
 Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>
Subject: [PULL 1/7] target/hexagon: read the old predicate value through C4
Date: Mon, 30 Nov 2026 10:28:28 -0800
Message-Id: <20261130182834.3899244-2-brian.cain@oss.qualcomm.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261130182834.3899244-1-brian.cain@oss.qualcomm.com>
References: <20261130182834.3899244-1-brian.cain@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
X-Proofpoint-ORIG-GUID: h2jxJBOZRN1apljhnNMqgs0vfVImVnID
X-Authority-Analysis: v=2.4 cv=YMQKWhGx c=1 sm=1 tr=0 ts=6b0dc05b cx=c_pps
 a=kVLUcbK0zfr7ocalXnG1qA==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=EUspDBNiAAAA:8 a=9fZTsBWXyneHJwdpUA4A:9 a=QEXdDO2ut3YA:10
 a=vr4QvYf-bLy2KjpDp97w:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA3MyBTYWx0ZWRfXyb0ZX8Jz7TmZ
 05HAVLk4YogsX5EC4pcdFUFUHCBnQ0WI329U03LVB52WDh7bdnAC+Y8C5UFZOHSELLyUmlgLZ5q
 +2PlMbToBg/+sBDKNli2lg7BDOb5A1g=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA3MyBTYWx0ZWRfX9o6E3OJoWrsG
 QMdIHZXC6G819WxIWrU3gZy3kUPYqInxs60eJAgFYKXQNNPVdRmgYHYoHY4mzrl6vFZAvF33qJV
 UNs2fZ8f3AiEmNUbPYucgszEnzdmVHiFnQ17i8bQkgrXq+E54NNKIoTgGHdKR7bm1rvkvVvn1P+
 ohN5JjZ6a4/Ir5FkuY252Y9Sb6lC+VBhZ+EbLub8a600Ix4AyhFRICbHt8ca4/Xu+8hebSZ4Vfx
 TVxOZmitlONcXNJzh9C4RmeLo6jcoKYdQ91THH4E95cTJnReh6jsZ9/HwsXkTypCm8SMGLUt8yU
 3gT2RtWAaLswUHl9Zd5RX+JCRgJcWg1UtAXwrSHog73/UJOVGVYPkNT/LxM0O3DDCiooHJfle5r
 Zl/lYHq+3UfANUrVM9k+vlGqGdGL/fNhLw2zbEHFEFMaUZ44GKsQ+8NLbWid2VWbjIl7PXPnwhZ
 qEogB5M1kqUN8yVoe+g==
X-Proofpoint-GUID: h2jxJBOZRN1apljhnNMqgs0vfVImVnID
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_05,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 suspectscore=0 priorityscore=1501 clxscore=1015 impostorscore=0
 bulkscore=0 lowpriorityscore=0 malwarescore=0 phishscore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300073
Received-SPF: pass client-ip=205.220.180.131;
 envelope-from=brian.cain@oss.qualcomm.com; helo=mx0b-0031df01.pphosted.com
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
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

RnJvbTogTWFyY28gTGllYmVsIDxtYXJjby5saWViZWxAb3NzLnF1YWxjb21tLmNvbT4KClRyYWNr
IEM0IHJlYWRzIGFzIHJlYWRzIG9mIGFsbCBmb3VyIHByZWRpY2F0ZXMuIFRoaXMgcHJldmVudHMg
dGhlCnBhY2tldCBzaG9ydCBjaXJjdWl0IGZyb20gZXhwb3NpbmcgYSBwcmVkaWNhdGUgcmVzdWx0
IHRvIGFuIG9sZC12YWx1ZQpjb250cm9sIHJlZ2lzdGVyIHJlYWQuCgpTaWduZWQtb2ZmLWJ5OiBN
YXJjbyBMaWViZWwgPG1hcmNvLmxpZWJlbEBvc3MucXVhbGNvbW0uY29tPgpSZXZpZXdlZC1ieTog
QnJpYW4gQ2FpbiA8YnJpYW4uY2FpbkBvc3MucXVhbGNvbW0uY29tPgpSZXZpZXdlZC1ieTogUGll
cnJpY2sgQm91dmllciA8cGllcnJpY2suYm91dmllckBvc3MucXVhbGNvbW0uY29tPgpTaWduZWQt
b2ZmLWJ5OiBCcmlhbiBDYWluIDxicmlhbi5jYWluQG9zcy5xdWFsY29tbS5jb20+Ci0tLQogdGFy
Z2V0L2hleGFnb24vdHJhbnNsYXRlLmggICAgICB8ICA2ICsrKysrLQogdGVzdHMvdGNnL2hleGFn
b24vcGFja2V0X3VzZXIuYyB8IDM4ICsrKysrKysrKysrKysrKysrKysrKysrKysrKysrKysrKwog
dGVzdHMvdGNnL2hleGFnb24vbWVzb24uYnVpbGQgICB8ICAxICsKIDMgZmlsZXMgY2hhbmdlZCwg
NDQgaW5zZXJ0aW9ucygrKSwgMSBkZWxldGlvbigtKQogY3JlYXRlIG1vZGUgMTAwNjQ0IHRlc3Rz
L3RjZy9oZXhhZ29uL3BhY2tldF91c2VyLmMKCmRpZmYgLS1naXQgYS90YXJnZXQvaGV4YWdvbi90
cmFuc2xhdGUuaCBiL3RhcmdldC9oZXhhZ29uL3RyYW5zbGF0ZS5oCmluZGV4IGJjM2I0OWFiMDZk
Li5jOTg4Yzg1ZjMzYiAxMDA2NDQKLS0tIGEvdGFyZ2V0L2hleGFnb24vdHJhbnNsYXRlLmgKKysr
IGIvdGFyZ2V0L2hleGFnb24vdHJhbnNsYXRlLmgKQEAgLTI0OCw3ICsyNDgsMTEgQEAgc3RhdGlj
IGlubGluZSB2b2lkIGN0eF9sb2dfcmVnX3dyaXRlX3BhaXIoRGlzYXNDb250ZXh0ICpjdHgsIGlu
dCBybnVtLAogCiBzdGF0aWMgaW5saW5lIHZvaWQgY3R4X2xvZ19yZWdfcmVhZChEaXNhc0NvbnRl
eHQgKmN0eCwgaW50IHJudW0pCiB7Ci0gICAgaWYgKHRlc3RfYml0KHJudW0sIGN0eC0+cmVnc193
cml0dGVuKSkgeworICAgIGlmIChybnVtID09IEhFWF9SRUdfUDNfMF9BTElBU0VEKSB7CisgICAg
ICAgIGZvciAoaW50IGkgPSAwOyBpIDwgTlVNX1BSRUdTOyBpKyspIHsKKyAgICAgICAgICAgIGN0
eF9sb2dfcHJlZF9yZWFkKGN0eCwgaSk7CisgICAgICAgIH0KKyAgICB9IGVsc2UgaWYgKHRlc3Rf
Yml0KHJudW0sIGN0eC0+cmVnc193cml0dGVuKSkgewogICAgICAgICBjdHgtPnJlYWRfYWZ0ZXJf
d3JpdGUgPSB0cnVlOwogICAgIH0KIH0KZGlmZiAtLWdpdCBhL3Rlc3RzL3RjZy9oZXhhZ29uL3Bh
Y2tldF91c2VyLmMgYi90ZXN0cy90Y2cvaGV4YWdvbi9wYWNrZXRfdXNlci5jCm5ldyBmaWxlIG1v
ZGUgMTAwNjQ0CmluZGV4IDAwMDAwMDAwMDAwLi4yN2FjMTdkZTc0NQotLS0gL2Rldi9udWxsCisr
KyBiL3Rlc3RzL3RjZy9oZXhhZ29uL3BhY2tldF91c2VyLmMKQEAgLTAsMCArMSwzOCBAQAorLyoK
KyAqIENvcHlyaWdodCAoYykgUXVhbGNvbW0gVGVjaG5vbG9naWVzLCBJbmMuIGFuZC9vciBpdHMg
c3Vic2lkaWFyaWVzLgorICogU1BEWC1MaWNlbnNlLUlkZW50aWZpZXI6IEdQTC0yLjAtb3ItbGF0
ZXIKKyAqLworCisjaW5jbHVkZSA8c3RkaW8uaD4KKyNpbmNsdWRlIDxzdGRpbnQuaD4KKworc3Rh
dGljIGludCBlcnI7CisKKyNpbmNsdWRlICJoZXhfdGVzdC5oIgorCitzdGF0aWMgdm9pZCB0ZXN0
X3ByZWRpY2F0ZV9yZWFkKHZvaWQpCit7CisgICAgdW5zaWduZWQgb2xkLCBuZXc7CisKKyAgICBh
c20gdm9sYXRpbGUoCisgICAgICAgICJyMCA9ICMweDEyXG4iCisgICAgICAgICJwMzowID0gcjBc
biIKKyAgICAgICAgIntcbiIKKyAgICAgICAgIiAgICBwMCA9IGNtcC5lcShyMCxyMClcbiIKKyAg
ICAgICAgIiAgICAlW29sZF0gPSBwMzowXG4iCisgICAgICAgICJ9XG4iCisgICAgICAgICIlW25l
d10gPSBwMzowXG4iCisgICAgICAgIDogW29sZF0gIj1yIihvbGQpLCBbbmV3XSAiPXIiKG5ldykK
KyAgICAgICAgOiA6ICJyMCIsICJwMCIsICJwMSIsICJwMiIsICJwMyIKKyAgICApOworICAgIC8q
IFBhY2tldCByZWFkcyBvbGQgQzQsIHRoZW4gY29tbWl0cyBQMC4gKi8KKyAgICBjaGVjazMyKG9s
ZCwgMHgxMik7CisgICAgY2hlY2szMihuZXcsIDB4ZmYpOworfQorCitpbnQgbWFpbih2b2lkKQor
eworICAgIHRlc3RfcHJlZGljYXRlX3JlYWQoKTsKKyAgICBwdXRzKGVyciA/ICJGQUlMIiA6ICJQ
QVNTIik7CisgICAgcmV0dXJuIGVyciAhPSAwOworfQpkaWZmIC0tZ2l0IGEvdGVzdHMvdGNnL2hl
eGFnb24vbWVzb24uYnVpbGQgYi90ZXN0cy90Y2cvaGV4YWdvbi9tZXNvbi5idWlsZAppbmRleCA3
MGY2NDc1NjU2Yy4uYjM2MzViZTNmY2IgMTAwNjQ0Ci0tLSBhL3Rlc3RzL3RjZy9oZXhhZ29uL21l
c29uLmJ1aWxkCisrKyBiL3Rlc3RzL3RjZy9oZXhhZ29uL21lc29uLmJ1aWxkCkBAIC05Niw2ICs5
Niw3IEBAIHRlc3RzICs9IHsKICAgJ21pc2MuYyc6IHsnY2ZsYWdzJzogW2NmbGFncywgJy1tdjcx
JywgJy1PMiddfSwKICAgJ211bHRpcGxlLXdyaXRlcy5jJzogeydjZmxhZ3MnOiBbY2ZsYWdzLCAn
LW1odngnXX0sCiAgICdvdmVyZmxvdy5jJzogeydjZmxhZ3MnOiBjZmxhZ3MsICdleGVfbmFtZSc6
ICdoZXgtb3ZlcmZsb3cnfSwKKyAgJ3BhY2tldF91c2VyLmMnOiB7J2NmbGFncyc6IFtjZmxhZ3Ms
ICctTzInXX0sCiAgICdwcmVnX2FsaWFzLmMnOiB7J2NmbGFncyc6IGNmbGFnc30sCiAgICdkdWFs
X3N0b3Jlcy5jJzogeydjZmxhZ3MnOiBjZmxhZ3N9LAogICAnZnJhbWVrZXkuYyc6IHsnY2ZsYWdz
JzogY2ZsYWdzfSwKLS0gCjIuMzQuMQoK

