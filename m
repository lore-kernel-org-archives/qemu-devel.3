Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 56BCB60A3819
	for <qemu-devel@archiver.kernel.org>; Mon, 30 Nov 2026 18:30:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=TDFnCQS9;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ODX9EYbL
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xY67d-0002WN-Je; Mon, 30 Nov 2026 13:29:05 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <brian.cain@oss.qualcomm.com>)
 id 1xY67T-0002PY-UN
 for qemu-devel@nongnu.org; Mon, 30 Nov 2026 13:28:57 -0500
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <brian.cain@oss.qualcomm.com>)
 id 1xY67O-0006O8-7W
 for qemu-devel@nongnu.org; Mon, 30 Nov 2026 13:28:53 -0500
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6AUHmccK1680766
 for <qemu-devel@nongnu.org>; Mon, 30 Nov 2026 18:28:48 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 t4yiT4ZvOadJwsbkfJ0kEjoeUFMWphMbnkkttUXjSyU=; b=TDFnCQS91hJ8aDEE
 gJj+V1tinQRJq79WlX6z5t+vx09KITu2fL/qyytXi5hnJNGCXH/LDS7eVCSLPt3p
 mCc2M0P4lCu71tJ/m/ScYnFMl/292vlbEdKn3au9/UV4jR5ZENtlDFvW3CYmVZTQ
 cffNWYwyFAnVhYy/0yhX2GyZRD6whW0Nf2+UL0P5lSt3ulzduBC1BrByauPglU3b
 69TyC/CqIgE0XT+CLgYcwSOk4L+jNap8fZNPJ+lIajqsDIz27rkTJL0JH0cRotJj
 s1OKrqDDgwkqPCNgb0nUIPKmLSZRdfiipcMfSENmE7aYO46UFEQhiAuqH3MShPal
 /lNGcg==
Received: from mail-dl1-f69.google.com (mail-dl1-f69.google.com [74.125.82.69])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j94jrjqkc-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-devel@nongnu.org>; Mon, 30 Nov 2026 18:28:48 +0000 (GMT)
Received: by mail-dl1-f69.google.com with SMTP id
 a92af1059eb24-1b588e4bd7fso6324957c88.0
 for <qemu-devel@nongnu.org>; Mon, 30 Nov 2026 10:28:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796063328; x=1796668128; darn=nongnu.org;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=t4yiT4ZvOadJwsbkfJ0kEjoeUFMWphMbnkkttUXjSyU=;
 b=ODX9EYbLhrSdJgsxEJgFangtBos/NTFyE79av2KHpGGgeAZOfD+SP4giW5M8yYNRrQ
 R1qF2Q4+UPbWrPUI0d1U5FeZ7DXUQkxDFZKyTxjkuFVpeVvPGZEgGDtezR9ZYMMwSbNe
 D9/BUnBrB2FFxlm0in77qWe2U8NbJgj1TAH51m70wbzfpiKOC36ifVnVCvOr7LRuczJG
 sQgWFSaAIq2lAA4Us31fdHtvoC8DDj72OKXW690KW/VV7U+odienVcDWfvTPAs20VH65
 RlJQlqocYEuZQQmxct34idzdoYdZz3cTG8d0Gs1cdTDnxr3HCmr8jjI69yrK+kkM9Xu6
 31yw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796063328; x=1796668128;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=t4yiT4ZvOadJwsbkfJ0kEjoeUFMWphMbnkkttUXjSyU=;
 b=t0rup0p0EwV0JsvLmXy9VKbV3HjiM5FxmWyWR3hVsO6jhRGM7H5h+JVJ5t1YNID/Jy
 c585P0KRowqStgN6/VNHDk4RFDjcpdRHP9dJMxKBRwPmNyZEFhx9cCe+hhlW+/yUWyeQ
 3fEZI5IPzupycY+eGLmMzRnBZgSA2dyY+axWL6q9Y3ppWBTS+tgLKi0qb15G2itb5/vv
 PuDcqWxl/HDXrXgqAx5MPTJUrjR5CsJm1pYRlgb0t8oMdpADhin2XbaMHSlxsKAen0er
 iUMELHeHKap8KM7L+Xq6dt0ZH3G+42GHWQqh4dcsEMeJeFnIO/z0jtgZ5+UTwaAnpP9t
 QnvQ==
X-Gm-Message-State: APuU4Z8gZBlCBbFsomtui3eiGgjj+z9clkLLrldJxEiRlO/nnNYPq1QW
 6sfNPfr5cfZdfnqLSLOYSF7XcSFUC+aentl5cKXr2hMgShf+ccdeAN9ja38Po1aMd4ERvegXiaE
 7Dv7i7Z3Gjw2OiVwrVV/2EJYkTausfPn5L7pb81C/6RCEv+M5wkxvxN0hb0WMHZojrQ==
X-Gm-Gg: AZFdTZeW2pzT1Qswgc1mhpEU+RMBNAQmVapr0upq206t5eOonFAwRX5BkzMJ2kjTQ+3
 7gMNHBwsqC1vFPRGLq1Gs+pd2AvALrmUaNNL3e1yu09yAs3ysZ4o6EEhm/PUF+QPFJlUiJA0Bd6
 OqTAf3Uf5Hq6TPWk6chsW1P8dr67DYMPbZ8lgAi39QtGOn+HdsemU7aPgt3ymds3Aw3VnaxvUoO
 0da3p2byWMgQNj9GrVNt3+PY093Kv1y8U2g/3xP9a9sj71hSso1EzZhSyM4Fb8cH5yKilMwjN9M
 9peEw4zH8whFlEGaHI3gdq4bBC0b0K1KUzqYKfp9LcFJ3Zov9bUWCoyns/RogooaedYpj8Zwu4G
 6NZ+3DoGiWuZ85vMxdFwasApmEHbljtVx9E5L130Ljl2HMvfKVvCMTpHD8Wa2pdzGFzT9P0fhPf
 LTa1BFZpkySapo0Ec40+Ev
X-Received: by 2002:a05:7022:e882:b0:1b5:481:ff0f with SMTP id
 a92af1059eb24-1b55692fd20mr34603569c88.32.1796063327577; 
 Mon, 30 Nov 2026 10:28:47 -0800 (PST)
X-Received: by 2002:a05:7022:e882:b0:1b5:481:ff0f with SMTP id
 a92af1059eb24-1b55692fd20mr34603544c88.32.1796063326881; 
 Mon, 30 Nov 2026 10:28:46 -0800 (PST)
Received: from hu-bcain-lv.qualcomm.com (Global_NAT1.qualcomm.com.
 [129.46.96.20]) by smtp.gmail.com with ESMTPSA id
 a92af1059eb24-1b55684c85fsm121343818c88.14.2026.11.30.10.28.45
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 30 Nov 2026 10:28:46 -0800 (PST)
From: Brian Cain <brian.cain@oss.qualcomm.com>
To: qemu-devel@nongnu.org, richard.henderson@linaro.org,
 peter.maydell@linaro.org
Cc: brian.cain@oss.qualcomm.com,
 Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>,
 Fabiano Rosas <farosas@suse.de>, Laurent Vivier <lvivier@redhat.com>,
 Paolo Bonzini <pbonzini@redhat.com>
Subject: [PULL 7/7] hw/hexagon: honor configured RAM backends
Date: Mon, 30 Nov 2026 10:28:34 -0800
Message-Id: <20261130182834.3899244-8-brian.cain@oss.qualcomm.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261130182834.3899244-1-brian.cain@oss.qualcomm.com>
References: <20261130182834.3899244-1-brian.cain@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA3MyBTYWx0ZWRfX/4wufR417tDh
 sQR6X2Ky8rbGlGUt5rSO/Z3KrpKziJxvJMRMLBu3LW4tzxml8GeToobs6jsr82ydtZeo6a9u7nU
 KcAqDvHMHuRtsc0znJhRWwpXvIpwVEGXL8SmFR5MpOxJ5ZwAUXdBkiGd/JbWWz/eAOGiJF2f4pi
 Js0eUQzDp/n6cknCm3sRDLsdFtmrboBOtmRnwzdORvL56IkGN1xc5uQQtl5H7aNlA7+TYawu45R
 +3TfCM3vS7W0YCEdFAZ69D8NiuHC4E5Uede5bRVVxpW/D6EMLz6LrF0/w+Zn3d4n8FWEMJLwQzd
 FeUFbPWtNNZkyrADcCIuwVQORLTLydWTe5/A7+oRYgrgA7zTSB5BZOJ2wPRZCk1DoJIg7Jl4OgG
 A/jJ+Md00vSzZMARNGIbtv38jOMi7km/SnED+G/jU5ta828ee3Igj4Rf/ZFF9Cpv56tpM268i7W
 I0G6jcb3MmjcdfUJoqg==
X-Proofpoint-ORIG-GUID: U4Fze7onL15uWEdg28Y2nZTQIT9hDVH3
X-Proofpoint-GUID: U4Fze7onL15uWEdg28Y2nZTQIT9hDVH3
X-Authority-Analysis: v=2.4 cv=NepzRGD4 c=1 sm=1 tr=0 ts=6b0dc060 cx=c_pps
 a=kVLUcbK0zfr7ocalXnG1qA==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=EUspDBNiAAAA:8 a=CClahisu4qSzJabnEcAA:9 a=QEXdDO2ut3YA:10
 a=vr4QvYf-bLy2KjpDp97w:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA3MyBTYWx0ZWRfX5Af1jrH5gplR
 MlZJyWrfHxmKd5SREkGdvhhlCQWhwOolf+IlTHZ1tXbQv+RetlbuqyMArITAQOf3k6Eyvt39dm1
 vAv3Xyb2XdoAhF6nJuYlO+KArRcVMTI=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_05,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 lowpriorityscore=0 malwarescore=0 phishscore=0
 priorityscore=1501 suspectscore=0 clxscore=1015 adultscore=0 spamscore=0
 bulkscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2611300073
Received-SPF: pass client-ip=205.220.168.131;
 envelope-from=brian.cain@oss.qualcomm.com; helo=mx0a-0031df01.pphosted.com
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

VGhlIEhleGFnb24gbWFjaGluZXMgY29uc3VtZWQgdGhlIE1hY2hpbmVTdGF0ZSBtZW1vcnktYmFj
a2VuZApjb25maWd1cmF0aW9uIGJ1dCBhbHdheXMgY3JlYXRlZCBhbmQgbWFwcGVkIGEgc2VwYXJh
dGUgRERSIHJlZ2lvbiwgc28KYSBtZW1vcnkgYmFja2VuZCBnaXZlbiB3aXRoIC1tYWNoaW5lIG1l
bW9yeS1iYWNrZW5kPSB3YXMgbmV2ZXIgdXNlZCBhcwpndWVzdCBtZW1vcnkuICBNYXAgdGhlIG1h
Y2hpbmUncyBjb25maWd1cmVkIFJBTSB3aGVuIHByZXNlbnQsIHNvIHRoYXQKZmlsZS1iYWNrZWQg
YW5kIHNoYXJlZCBtZW1vcnkgKGFzIHVzZWQgYnkgdGhlIG1pZ3JhdGlvbiB0ZXN0cykgaXMKYWN0
dWFsbHkgZ3Vlc3QgbWVtb3J5LiAgS2VlcCB0aGUgYm9hcmQtYWxsb2NhdGVkIFJBTSBhcyB0aGUg
ZmFsbGJhY2suCgpBZGQgYSByZWdyZXNzaW9uIHRlc3QgdGhhdCB3cml0ZXMgZ3Vlc3QgRERSIGFu
ZCB2ZXJpZmllcyB0aGUgYnl0ZXMKdGhyb3VnaCB0aGUgYmFja2luZyBmaWxlLiAgSXQgZmFpbHMg
d2l0aG91dCB0aGlzIGNoYW5nZS4KClJldmlld2VkLWJ5OiBQaWVycmljayBCb3V2aWVyIDxwaWVy
cmljay5ib3V2aWVyQG9zcy5xdWFsY29tbS5jb20+ClNpZ25lZC1vZmYtYnk6IEJyaWFuIENhaW4g
PGJyaWFuLmNhaW5Ab3NzLnF1YWxjb21tLmNvbT4KLS0tCiBody9oZXhhZ29uL2hleC1zdWJzeXMu
YyAgICAgICAgICAgfCAxMCArKysrKysrLS0tCiB0ZXN0cy9xdGVzdC9oZXhhZ29uLWNvbmZpZy10
ZXN0LmMgfCAyNiArKysrKysrKysrKysrKysrKysrKysrKysrKwogMiBmaWxlcyBjaGFuZ2VkLCAz
MyBpbnNlcnRpb25zKCspLCAzIGRlbGV0aW9ucygtKQoKZGlmZiAtLWdpdCBhL2h3L2hleGFnb24v
aGV4LXN1YnN5cy5jIGIvaHcvaGV4YWdvbi9oZXgtc3Vic3lzLmMKaW5kZXggNTJlYzBjYWRhY2Mu
LjExMDNkMmI1NTZjIDEwMDY0NAotLS0gYS9ody9oZXhhZ29uL2hleC1zdWJzeXMuYworKysgYi9o
dy9oZXhhZ29uL2hleC1zdWJzeXMuYwpAQCAtMTYzLDEyICsxNjMsMTYgQEAgdm9pZCBoZXhfc3Vi
c3lzX2NyZWF0ZShIZXhhZ29uQ29tbW9uTWFjaGluZVN0YXRlICpobXMsCiB7CiAgICAgTWFjaGlu
ZVN0YXRlICptYWNoaW5lID0gTUFDSElORShobXMpOwogICAgIE1lbW9yeVJlZ2lvbiAqc3lzbWVt
ID0gZ2V0X3N5c3RlbV9tZW1vcnkoKTsKKyAgICBNZW1vcnlSZWdpb24gKnJhbSA9IG1hY2hpbmUt
PnJhbTsKICAgICBzaXplX3QgaTsKIAogICAgIC8qIE1haW4gRERSLiAqLwotICAgIG1lbW9yeV9y
ZWdpb25faW5pdF9yYW0oJmhtcy0+cmFtLCBOVUxMLCAiZGRyLnJhbSIsIG1hY2hpbmUtPnJhbV9z
aXplLAotICAgICAgICAgICAgICAgICAgICAgICAgICAgJmVycm9yX2ZhdGFsKTsKLSAgICBtZW1v
cnlfcmVnaW9uX2FkZF9zdWJyZWdpb24oc3lzbWVtLCBtX2NmZy0+ZGRyX2Jhc2UsICZobXMtPnJh
bSk7CisgICAgaWYgKCFyYW0pIHsKKyAgICAgICAgbWVtb3J5X3JlZ2lvbl9pbml0X3JhbSgmaG1z
LT5yYW0sIE5VTEwsICJkZHIucmFtIiwgbWFjaGluZS0+cmFtX3NpemUsCisgICAgICAgICAgICAg
ICAgICAgICAgICAgICAgICAgJmVycm9yX2ZhdGFsKTsKKyAgICAgICAgcmFtID0gJmhtcy0+cmFt
OworICAgIH0KKyAgICBtZW1vcnlfcmVnaW9uX2FkZF9zdWJyZWdpb24oc3lzbWVtLCBtX2NmZy0+
ZGRyX2Jhc2UsIHJhbSk7CiAKICAgICAvKiBDb25maWctdGFibGUgUk9NIGFuZCB0aGUgYmxvYiB0
aGF0IGJhY2tzIGl0LiAqLwogICAgIG1lbW9yeV9yZWdpb25faW5pdF9yb20oJmhtcy0+Y2ZndGFi
bGVfcm9tLCBOVUxMLCAiY29uZmlnX3RhYmxlLnJvbSIsCmRpZmYgLS1naXQgYS90ZXN0cy9xdGVz
dC9oZXhhZ29uLWNvbmZpZy10ZXN0LmMgYi90ZXN0cy9xdGVzdC9oZXhhZ29uLWNvbmZpZy10ZXN0
LmMKaW5kZXggOTU1NGZjZTU3Y2EuLmQ0ZGM5YTJkM2YwIDEwMDY0NAotLS0gYS90ZXN0cy9xdGVz
dC9oZXhhZ29uLWNvbmZpZy10ZXN0LmMKKysrIGIvdGVzdHMvcXRlc3QvaGV4YWdvbi1jb25maWct
dGVzdC5jCkBAIC02MCw2ICs2MCwzMSBAQCBzdGF0aWMgdm9pZCB0ZXN0X2NvbmZpZ190YWJsZShn
Y29uc3Rwb2ludGVyIGRhdGEpCiAgICAgcXRlc3RfZW5kKCk7CiB9CiAKKy8qIFRoZSB2aXJ0IG1h
Y2hpbmUgbWFwcyBERFIgYXQgZ3Vlc3QgcGh5c2ljYWwgYWRkcmVzcyAwLiAqLworc3RhdGljIHZv
aWQgdGVzdF9tZW1vcnlfYmFja2VuZCh2b2lkKQoreworICAgIGdfYXV0b2ZyZWUgY2hhciAqcGF0
aCA9IE5VTEw7CisgICAgZ19hdXRvZnJlZSBjaGFyICphcmdzID0gTlVMTDsKKyAgICBjb25zdCB1
aW50OF90IGV4cGVjdGVkW10gPSB7IDB4MTIsIDB4MzQsIDB4NTYsIDB4NzggfTsKKyAgICB1aW50
OF90IGFjdHVhbFs0XTsKKyAgICBpbnQgZmQgPSBnX2ZpbGVfb3Blbl90bXAoImhleGFnb24tcmFt
LVhYWFhYWCIsICZwYXRoLCBOVUxMKTsKKworICAgIGdfYXNzZXJ0X2NtcGludChmZCwgPj0sIDAp
OworICAgIGdfYXNzZXJ0X2NtcGludChmdHJ1bmNhdGUoZmQsIDE2ICogMTAyNCAqIDEwMjQpLCA9
PSwgMCk7CisgICAgYXJncyA9IGdfc3RyZHVwX3ByaW50ZigiLW1hY2hpbmUgdmlydCxtZW1vcnkt
YmFja2VuZD1yYW0gLW0gMTZNICIKKyAgICAgICAgICAgICAgICAgICAgICAgICAgICItb2JqZWN0
IG1lbW9yeS1iYWNrZW5kLWZpbGUsaWQ9cmFtLHNpemU9MTZNLCIKKyAgICAgICAgICAgICAgICAg
ICAgICAgICAgICJzaGFyZT1vbixtZW0tcGF0aD0lcyIsIHBhdGgpOworICAgIHF0ZXN0X3N0YXJ0
KGFyZ3MpOworICAgIC8qIFFFTVUgaGFzIHRoZSBmaWxlIG9wZW4gbm93LCBzbyBub3RoaW5nIGlz
IGxlZnQgYmVoaW5kIG9uIGZhaWx1cmUuICovCisgICAgdW5saW5rKHBhdGgpOworICAgIHdyaXRl
bCgweDEwMDAsIDB4Nzg1NjM0MTIpOworICAgIGdfYXNzZXJ0X2NtcGludChsc2VlayhmZCwgMHgx
MDAwLCBTRUVLX1NFVCksID09LCAweDEwMDApOworICAgIGdfYXNzZXJ0X2NtcGludChyZWFkKGZk
LCBhY3R1YWwsIHNpemVvZihhY3R1YWwpKSwgPT0sIHNpemVvZihhY3R1YWwpKTsKKyAgICBnX2Fz
c2VydF9jbXBtZW0oYWN0dWFsLCBzaXplb2YoYWN0dWFsKSwgZXhwZWN0ZWQsIHNpemVvZihleHBl
Y3RlZCkpOworICAgIHF0ZXN0X2VuZCgpOworICAgIGNsb3NlKGZkKTsKK30KKwogaW50IG1haW4o
aW50IGFyZ2MsIGNoYXIgKiphcmd2KQogewogICAgIHNpemVfdCBpOwpAQCAtNzQsNSArOTksNiBA
QCBpbnQgbWFpbihpbnQgYXJnYywgY2hhciAqKmFyZ3YpCiAgICAgICAgIHF0ZXN0X2FkZF9kYXRh
X2Z1bmMocGF0aCwgbWMsIHRlc3RfY29uZmlnX3RhYmxlKTsKICAgICB9CiAKKyAgICBxdGVzdF9h
ZGRfZnVuYygiL2NvbmZpZy9tZW1vcnktYmFja2VuZCIsIHRlc3RfbWVtb3J5X2JhY2tlbmQpOwog
ICAgIHJldHVybiBnX3Rlc3RfcnVuKCk7CiB9Ci0tIAoyLjM0LjEKCg==

