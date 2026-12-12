Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1A92C606A31A
	for <qemu-devel@archiver.kernel.org>; Sat, 12 Dec 2026 15:52:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=kJOLt6Xu;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Dl/vvxp1
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xcPMh-00069t-DI; Sat, 12 Dec 2026 10:50:27 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <brian.cain@oss.qualcomm.com>)
 id 1xcPMe-00066b-AT
 for qemu-devel@nongnu.org; Sat, 12 Dec 2026 10:50:24 -0500
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <brian.cain@oss.qualcomm.com>)
 id 1xcPMc-0005je-78
 for qemu-devel@nongnu.org; Sat, 12 Dec 2026 10:50:24 -0500
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BC58vpD2605930
 for <qemu-devel@nongnu.org>; Sat, 12 Dec 2026 15:50:21 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 vS2Huv/hl4vKOuR2wx5WtSbQK3/aBKUP49d0Bkk1Kc0=; b=kJOLt6XuMojfRUuT
 NNCi9OGzhggX6w0y1YlqF0tNcZGa23HwdYuC3jsLRoN29k/hxHs8mIFqRJVg724h
 EnLaWGPi8yXJoTuIF+1tsdE4gFIluaJWZ4kNdOfcd3ecRIqNKXrPhj+7Gz2Nmvwv
 GdXVmvLdhkP+uKdH6h39+fTlUjGc1WvD4X9Ni4UgzHUePlRJpa/HwGvQw7RQ+Jt0
 Xzj6Kiiayoff768w3Zy6qx8avYDJDkWtmjUHjqKrBc4pVJ6IaBKSaTbQ2wrJSuCt
 wK15NAA7HRxtzQRpWzYj02f2/CMBnI5XkSbuJS8e9Yo7JU0H4KUG7sQnRjZGfslL
 yNI5tg==
Received: from mail-dy1-f198.google.com (mail-dy1-f198.google.com
 [74.125.82.198])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgykt0yxq-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-devel@nongnu.org>; Sat, 12 Dec 2026 15:50:20 +0000 (GMT)
Received: by mail-dy1-f198.google.com with SMTP id
 5a478bee46e88-3869865a304so5722394eec.0
 for <qemu-devel@nongnu.org>; Sat, 12 Dec 2026 07:50:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797090620; x=1797695420; darn=nongnu.org;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=vS2Huv/hl4vKOuR2wx5WtSbQK3/aBKUP49d0Bkk1Kc0=;
 b=Dl/vvxp1cRqgk+PjwsQii/4Po9PH4AF3zFz2FGuTaJlYeFEQlHIN41otRBBTFRcKVH
 JGI3Hja+3s8OAjOa3DKh+spDdNwiFiaoEVd3s59yHOEHJ4kCafHbaMxXHobGPUIzEn9f
 LsXS1ebBpTcf21NuABCVB60Mho67bxfQcqP6LhwOe7r+8izduFq/XE+tjoJeoadV6Q+V
 wUxAnR0GZZbnaVA7XcSyn3uvSe/Hiq5i76QYbvVYE94ZL10nb5DY+K8x3ZeDiCYZ4vJn
 RGu6V1H2jdpxi7LzXIbr+qm3rX1FhsOOHtN0rw49w0VW1fz6RTUdfjgiljhNv87cBxqr
 +CiQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797090620; x=1797695420;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=vS2Huv/hl4vKOuR2wx5WtSbQK3/aBKUP49d0Bkk1Kc0=;
 b=Qj3X/txlcsfej9YQpa20C/x2fD8JF4B+QN4V7M2pcl5Lq7lz0HKcfyXQkdZnLejMq6
 8qc6qcTRVlZtWoIUi2ZDpI6s/XSxTucL0ECtkdzn8RQ0aS15lqmqfPPssVs3MSGhwcQz
 hoiTJ/5zvmBtM5p22KxUrcmyD6tOdt95HPuWBhNbH1vItvuqCgMMXQ2/A6oQLebaZtZT
 8z7muC3B1TALvBpCdzbybxbYWu8y8u78BDqQQQr197HneIoXfeOUaLg82vOSNcRcx9Ze
 seynBgU5GBginSmb6JrbNx9Ur8mNh6i4WoT1F2QZau4KOGDWuCv6infs/VHxIYYZ8ScS
 NDoQ==
X-Gm-Message-State: AB4q+uHsCD7WnpIey0m3a9HF7/c7cUQEiq5L6CncWDGiEYjuVDvB/kjb
 SqoMp3ss+T1pi4ef2Iw7f5hCeprPJN6gpeOB5jbdJVJUjNfc0zh5jS7Y3N6Jqx9IRWOsJxVja8U
 lDSvByxINSQmzuZGUOda904xRALGfGpbMzWrdX7bGOCu1jyGrto9X/z8usk2gPDlcXA==
X-Gm-Gg: AZFdTZe6f4cLk/j+uIbNDDfFFyA1bOAKPoOz0ib7nyQk1F1eOHrEg9vCoXZXoob19WF
 L8eojKVQ6yHJ0s74921VfAaRjg63I0QmbVotCcBITltZvdsZQfbKIvB52/zZNJJNPo9TxmP88FW
 9Xhsikw7j+3hMz4XBNJlEpsrVxIbv55fYSpMhgA34FYdglzLd3xhyLNqTdGFGBU4g8wRo+6KxRM
 mHIWICadn19z5J7LY3cQWL6nLSESgipLJVcLGtYZabU1sPmd2KZc/F2JejuLQORxFFLWuRIGWo4
 yj1ad+Grcbz+oYgJ9qXf0t81U6YOIhd4iw+Rb/E31AyH7nR7PT0pVQqgkujQItG5nkUZ4RalUDY
 Z5Kh6i0TUiBLGJqoOaV/HxurUcdq+kyWxTFNxTdolM5GNCd064layyMJvgqOdNPxPTYFEIVRmpL
 kNypcxgMarkpYH6PPdQyoq
X-Received: by 2002:a05:7300:2215:b0:36d:3c0f:cc6f with SMTP id
 5a478bee46e88-389fc803c93mr1477918eec.3.1797090620126; 
 Sat, 12 Dec 2026 07:50:20 -0800 (PST)
X-Received: by 2002:a05:7300:2215:b0:36d:3c0f:cc6f with SMTP id
 5a478bee46e88-389fc803c93mr1477896eec.3.1797090619537; 
 Sat, 12 Dec 2026 07:50:19 -0800 (PST)
Received: from hu-bcain-lv.qualcomm.com (Global_NAT1.qualcomm.com.
 [129.46.96.20]) by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-389f758f6a2sm8275412eec.9.2026.12.12.07.50.18
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 12 Dec 2026 07:50:18 -0800 (PST)
From: Brian Cain <brian.cain@oss.qualcomm.com>
To: qemu-devel@nongnu.org
Cc: Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>,
 Brian Cain <brian.cain@oss.qualcomm.com>
Subject: [PATCH 07/11] tests/tcg/hexagon: add a QFloat sweep and an hf round
 trip test
Date: Sat, 12 Dec 2026 07:50:02 -0800
Message-Id: <20261212155006.1321281-8-brian.cain@oss.qualcomm.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261212155006.1321281-1-brian.cain@oss.qualcomm.com>
References: <20261212155006.1321281-1-brian.cain@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
X-Authority-Analysis: v=2.4 cv=Zs14uN7G c=1 sm=1 tr=0 ts=6b1d6d3c cx=c_pps
 a=wEP8DlPgTf/vqF+yE6f9lg==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=J1dbXRmjabeSyA1P:21 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=EUspDBNiAAAA:8 a=DZl_OWrFaZK2uUVVHmkA:9 a=QEXdDO2ut3YA:10
 a=bBxd6f-gb0O0v-kibOvt:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEyMDA2MiBTYWx0ZWRfX+pRxf7WgP1g6
 zbjU5xGxxu8kuzSZNOU6PAFV6+jQEyu4LMoY0EJXF4bDxh0vY3CGgCHRXkDLJcaArKCv/pMW2vH
 +489iN7xIFeezliSkdZqgTZq8tNmGyiUYtXmsz91jI4w341cFKwzWyfPAl3PMN+BI97JzIMPdaH
 SsXeEpdhxi9TS/b2JuxFzn7gFrQtkI2jnBiRcPhWe1jvg62pmyzu6pjhg8JgwHbSL9RrHIN72HO
 d+Og9ithet0jfhcoXi3iZ0CK+8UPJc9Nuo6yRZZTwBEamNtsAcNQ0A9R/HIpfXVm18u3wpdFzv2
 ba3pFyXQOGgNdRsUZNggp5M7W0vtE4XHibj2go2ztYZQfWzCXEJDk79Dr4cfQPwaDlZ/dFNIRVi
 IPzyCTLOUzXyafatVqwaLuOWLLo4joBG+/YHjnRjzbfuxPgZAEkSjvqiCrw3ZFJVwBSlW+J9RMC
 m0rd9iaOeqU+Y8gk+kg==
X-Proofpoint-GUID: YvQBOyJ34-iKAN5devsYPSrNhJEibNup
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEyMDA2MiBTYWx0ZWRfX3rXYrOT8RQXF
 mUB+OfddEghZDYQEEFT/u9j9XHY+78TE9EdIepMh5g5H0x+W7iuiikgtUc5VCxXGr+GDj5XoQqE
 +uBrdG9y3SVhhl9zXQhp79eGKH9pUdA=
X-Proofpoint-ORIG-GUID: YvQBOyJ34-iKAN5devsYPSrNhJEibNup
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_06,2026-12-12_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 impostorscore=0 clxscore=1015 suspectscore=0 malwarescore=0
 priorityscore=1501 spamscore=0 bulkscore=0 lowpriorityscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612120062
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
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

SGFzaCB0aGUgcmVzdWx0cyBvZiByYW5kb20gb3BlcmFuZHMgYW5kIGNoYWlucyBvZiBvcHMgaW4g
cWZsb2F0X2V4dCwgYW5kCmNoZWNrIHRoYXQgcWYxNiBhbmQgaGYgY29udmVydCBiYWNrIGFuZCBm
b3J0aCBpbiBxZmxvYXRfdjgxLgoKU2lnbmVkLW9mZi1ieTogQnJpYW4gQ2FpbiA8YnJpYW4uY2Fp
bkBvc3MucXVhbGNvbW0uY29tPgotLS0KIHRlc3RzL3RjZy9oZXhhZ29uL3FmbG9hdF9leHQuYyB8
IDg0ICsrKysrKysrKysrKysrKysrKysrKysrKysrKysrKysrLS0KIHRlc3RzL3RjZy9oZXhhZ29u
L3FmbG9hdF92ODEuYyB8IDQ0ICsrKysrKysrKysrKysrKysrKwogMiBmaWxlcyBjaGFuZ2VkLCAx
MjUgaW5zZXJ0aW9ucygrKSwgMyBkZWxldGlvbnMoLSkKCmRpZmYgLS1naXQgYS90ZXN0cy90Y2cv
aGV4YWdvbi9xZmxvYXRfZXh0LmMgYi90ZXN0cy90Y2cvaGV4YWdvbi9xZmxvYXRfZXh0LmMKaW5k
ZXggOGI3YWY3YzNhNmMuLjNkNTdiMDkwMWQ2IDEwMDY0NAotLS0gYS90ZXN0cy90Y2cvaGV4YWdv
bi9xZmxvYXRfZXh0LmMKKysrIGIvdGVzdHMvdGNnL2hleGFnb24vcWZsb2F0X2V4dC5jCkBAIC0y
LDkgKzIsMTEgQEAKICAqIFJlc3VsdHMgb2YgdGhlIFFGbG9hdCBhcml0aG1ldGljIG9mIHY3OSBh
bmQgbGF0ZXIsIHdob3NlIHFmMzIgYW5kIHFmMTYKICAqIHZhbHVlcyBjYXJyeSBleHRlbnNpb24g
Yml0cyB0aGF0IG1ha2UgdGhlaXIgcm91bmRpbmcgZXhhY3QuCiAgKgotICogVGhlIGNhc2VzIGNo
ZWNrIHRoZSBzaWduIG9mIGEgemVybywgdGhlIGV4cG9uZW50IG9mIGEgemVybywgdGhlIHJvdW5k
aW5nCi0gKiBvZiBhbiBleGFjdCBuZWdhdGl2ZSByZXN1bHQgYW5kIHRoZSByb3VuZGluZyBvZiBh
IGRlbm9ybWFsIElFRUUgcmVzdWx0LiAgVGhlCi0gKiB0ZXN0IG11c3QgYmUgcnVuIG9uIGEgdjc5
IG9yIGxhdGVyIENQVTogdGhlIHJlc3VsdHMgb2YgdGhlIGVhcmxpZXIgb25lcworICogVGhlIGV4
cGxpY2l0IGNhc2VzIGNoZWNrIHRoZSBzaWduIG9mIGEgemVybywgdGhlIGV4cG9uZW50IG9mIGEg
emVybywgdGhlCisgKiByb3VuZGluZyBvZiBhbiBleGFjdCBuZWdhdGl2ZSByZXN1bHQsIGEgc2ln
bmlmaWNhbmQgb2YgLTIgYW5kIHRoZSByb3VuZGluZworICogb2YgYSBkZW5vcm1hbCBJRUVFIHJl
c3VsdC4gIFRoZSBzd2VlcCBjb3ZlcnMgdGhlIHNhbWUgYXJlYXMgd2l0aCByYW5kb20KKyAqIG9w
ZXJhbmRzLCBhbmQgY2hhaW5zIG9mIG9wcyB0aGF0IHVzZSB0aGUgZXh0ZW5zaW9uIGJpdHMgb2Yg
ZWFybGllciByZXN1bHRzLgorICogVGhlIHRlc3QgbXVzdCBiZSBydW4gb24gYSB2Nzkgb3IgbGF0
ZXIgQ1BVOiB0aGUgcmVzdWx0cyBvZiB0aGUgZWFybGllciBvbmVzCiAgKiBkaWZmZXIuCiAgKgog
ICogQ29weXJpZ2h0IChjKSBRdWFsY29tbSBUZWNobm9sb2dpZXMsIEluYy4gYW5kL29yIGl0cyBz
dWJzaWRpYXJpZXMuCkBAIC0xNTQsNiArMTU2LDgwIEBAIHN0YXRpYyBjb25zdCBzdHJ1Y3Qgewog
ICAgIHsgMSwgMHg4MDAwLCAweDAwMDAsIDB4ODAwMCB9LAogfTsKIAorc3RhdGljIHVpbnQ2NF90
IHJuZyA9IDB4OWUzNzc5Yjk3ZjRhN2MxNVVMTDsKKworc3RhdGljIHVpbnQzMl90IHJuZCh2b2lk
KQoreworICAgIHJuZyBePSBybmcgPDwgMTM7CisgICAgcm5nIF49IHJuZyA+PiA3OworICAgIHJu
ZyBePSBybmcgPDwgMTc7CisgICAgcmV0dXJuIHJuZyA+PiAxNjsKK30KKworLyogWmVyb3MsIGRl
bm9ybWFscywgYW5kIHZhbHVlcyBvZiBhIGZldyBiaW5hZGVzIGFyb3VuZCAxICovCitzdGF0aWMg
dWludDMyX3QgcmFuZF9zZih2b2lkKQoreworICAgIHVpbnQzMl90IGtpbmQgPSBybmQoKSAlIDg7
CisgICAgdWludDMyX3Qgc2lnbiA9IChybmQoKSAmIDEpIDw8IDMxOworICAgIHVpbnQzMl90IGZy
YWMgPSAocm5kKCkgJiAxKSA/IDAgOiBybmQoKSAmIDB4N2ZmZmZmOworCisgICAgaWYgKGtpbmQg
PT0gMCkgeworICAgICAgICByZXR1cm4gc2lnbjsKKyAgICB9CisgICAgaWYgKGtpbmQgPT0gMSkg
eworICAgICAgICByZXR1cm4gc2lnbiB8IChybmQoKSAmIDB4N2ZmZmZmKTsKKyAgICB9CisgICAg
cmV0dXJuIHNpZ24gfCAoKDEyNCArIHJuZCgpICUgOCkgPDwgMjMpIHwgZnJhYzsKK30KKworc3Rh
dGljIHVpbnQxNl90IHJhbmRfaGYodm9pZCkKK3sKKyAgICB1aW50MzJfdCBraW5kID0gcm5kKCkg
JSA4OworICAgIHVpbnQxNl90IHNpZ24gPSAocm5kKCkgJiAxKSA8PCAxNTsKKyAgICB1aW50MTZf
dCBmcmFjID0gKHJuZCgpICYgMSkgPyAwIDogcm5kKCkgJiAweDNmZjsKKworICAgIGlmIChraW5k
ID09IDApIHsKKyAgICAgICAgcmV0dXJuIHNpZ247CisgICAgfQorICAgIGlmIChraW5kID09IDEp
IHsKKyAgICAgICAgcmV0dXJuIHNpZ24gfCAocm5kKCkgJiAweDNmZik7CisgICAgfQorICAgIHJl
dHVybiBzaWduIHwgKCgxMiArIHJuZCgpICUgOCkgPDwgMTApIHwgZnJhYzsKK30KKworc3RhdGlj
IHVpbnQ2NF90IGZudih1aW50NjRfdCBoLCB1aW50MzJfdCB3KQoreworICAgIHJldHVybiAoaCBe
IHcpICogMHgxMDAwMDAwMDFiM1VMTDsKK30KKworc3RhdGljIHVpbnQ2NF90IHN3ZWVwX3NmKHZv
aWQpCit7CisgICAgdWludDY0X3QgaCA9IDB4Y2JmMjljZTQ4NDIyMjMyNVVMTDsKKworICAgIGZv
ciAoaW50IGkgPSAwOyBpIDwgMTUwMDsgaSsrKSB7CisgICAgICAgIHVpbnQzMl90IGEgPSByYW5k
X3NmKCksIGIgPSByYW5kX3NmKCk7CisKKyAgICAgICAgZm9yIChpbnQgb3AgPSBBREQ7IG9wIDw9
IE1QWV9ORUc7IG9wKyspIHsKKyAgICAgICAgICAgIGggPSBmbnYoaCwgc2Zfb3Aob3AsIGEsIGIp
KTsKKyAgICAgICAgfQorICAgIH0KKyAgICByZXR1cm4gaDsKK30KKworc3RhdGljIHVpbnQ2NF90
IHN3ZWVwX2hmKHZvaWQpCit7CisgICAgdWludDY0X3QgaCA9IDB4Y2JmMjljZTQ4NDIyMjMyNVVM
TDsKKworICAgIGZvciAoaW50IGkgPSAwOyBpIDwgMTUwMDsgaSsrKSB7CisgICAgICAgIHVpbnQx
Nl90IGEgPSByYW5kX2hmKCksIGIgPSByYW5kX2hmKCk7CisKKyAgICAgICAgZm9yIChpbnQgb3Ag
PSBBREQ7IG9wIDw9IE1QWV9ORUc7IG9wKyspIHsKKyAgICAgICAgICAgIGggPSBmbnYoaCwgaGZf
b3Aob3AsIGEsIGIpKTsKKyAgICAgICAgfQorICAgIH0KKyAgICByZXR1cm4gaDsKK30KKwogaW50
IG1haW4odm9pZCkKIHsKICAgICAvKiBUaGUgZXh0ZW5zaW9uIGJpdHMgb2YgdGhlIFFGbG9hdCBh
cmUgdGhvc2Ugb2Ygdjc5IGFuZCBsYXRlci4gKi8KQEAgLTE3Nyw2ICsyNTMsOCBAQCBpbnQgbWFp
bih2b2lkKQogICAgICAgICB9CiAgICAgICAgIGNoZWNrMTYoZ290LCBoZl9jYXNlc1tpXS5leHBl
Y3QpOwogICAgIH0KKyAgICBjaGVjazY0KHN3ZWVwX3NmKCksIDB4MDE2N2I1ZGU3MGQ0ZWI0ZFVM
TCk7CisgICAgY2hlY2s2NChzd2VlcF9oZigpLCAweGJmM2IyODNhZDNiZDcxNTVVTEwpOwogCiAg
ICAgcHV0cyhlcnIgPyAiRkFJTCIgOiAiUEFTUyIpOwogICAgIHJldHVybiBlcnIgPyAxIDogMDsK
ZGlmZiAtLWdpdCBhL3Rlc3RzL3RjZy9oZXhhZ29uL3FmbG9hdF92ODEuYyBiL3Rlc3RzL3RjZy9o
ZXhhZ29uL3FmbG9hdF92ODEuYwppbmRleCAwMTNkODU4YTIwOC4uMWIyMjM5NDI4YjYgMTAwNjQ0
Ci0tLSBhL3Rlc3RzL3RjZy9oZXhhZ29uL3FmbG9hdF92ODEuYworKysgYi90ZXN0cy90Y2cvaGV4
YWdvbi9xZmxvYXRfdjgxLmMKQEAgLTQ3OCw2ICs0NzgsNDkgQEAgc3RhdGljIHZvaWQgdGVzdF9x
ZjMyX3RvX3NmX3N1Ym5vcm1hbCh2b2lkKQogICAgIH0KIH0KIAorLyoKKyAqIENvbnZlcnRpbmcg
YW4gaGYgdmFsdWUgdGhhdCBoYXMgZmV3IHNpZ25pZmljYW50IGJpdHMgdG8gcWYxNiBhbmQgYmFj
ayBtdXN0CisgKiBnaXZlIHRoZSBzYW1lIHZhbHVlLCB3aGljaCBjaGVja3MgdGhlIGV4dGVuc2lv
biBiaXRzIGFzIHdlbGwuCisgKi8KK3N0YXRpYyB1aW50MTZfdCBzbWFsbF9oZihpbnQgY29kZSkK
K3sKKyAgICBpbnQgZSA9IChjb2RlID4+IDMpICYgMHhmOworICAgIGludCBmcmFjID0gY29kZSAm
IDc7CisgICAgX0Zsb2F0MTYgaCA9IGUgPyBfX2J1aWx0aW5fc2NhbGJuKDggfCBmcmFjLCBlIC0g
MTApCisgICAgICAgICAgICAgICAgICAgOiBfX2J1aWx0aW5fc2NhbGJuKGZyYWMsIC05KTsKKyAg
ICB1aW50MTZfdCBiaXRzOworCisgICAgaWYgKGNvZGUgJiAweDgwKSB7CisgICAgICAgIGggPSAt
aDsKKyAgICB9CisgICAgbWVtY3B5KCZiaXRzLCAmaCwgc2l6ZW9mKGJpdHMpKTsKKyAgICByZXR1
cm4gYml0czsKK30KKworc3RhdGljIHZvaWQgdGVzdF9xZjE2X2hmX3JvdW5kX3RyaXAodm9pZCkK
K3sKKyAgICBmb3IgKGludCBibGsgPSAwOyBibGsgPCAyOyBibGsrKykgeworICAgICAgICBNTVZl
Y3RvciBpbnB1dDsKKworICAgICAgICBmb3IgKGludCBpID0gMDsgaSA8IE1BWF9WRUNfU0laRV9C
WVRFUyAvIDI7IGkrKykgeworICAgICAgICAgICAgaW50IGNvZGUgPSBibGsgKiBNQVhfVkVDX1NJ
WkVfQllURVMgLyAyICsgaTsKKworICAgICAgICAgICAgLyogMHg4MCB3b3VsZCBiZSBuZWdhdGl2
ZSB6ZXJvICovCisgICAgICAgICAgICBpbnB1dC51aFtpXSA9IGNvZGUgPT0gMHg4MCA/IDAgOiBz
bWFsbF9oZihjb2RlKTsKKyAgICAgICAgICAgIGV4cGVjdFswXS51aFtpXSA9IGlucHV0LnVoW2ld
OworICAgICAgICB9CisgICAgICAgIGFzbSB2b2xhdGlsZSgKKyAgICAgICAgICAgICJ2MiA9IHZt
ZW11KCVbaW5dKVxuIgorICAgICAgICAgICAgInYwLnFmMTYgPSB2Mi5oZlxuIgorICAgICAgICAg
ICAgInYxLmhmID0gdjAucWYxNlxuIgorICAgICAgICAgICAgInZtZW11KCVbb3V0XSkgPSB2MVxu
IgorICAgICAgICAgICAgOgorICAgICAgICAgICAgOiBbaW5dICJyIigmaW5wdXQpLCBbb3V0XSAi
ciIoJm91dHB1dFswXSkKKyAgICAgICAgICAgIDogInYwIiwgInYxIiwgInYyIiwgIm1lbW9yeSIp
OworICAgICAgICBjaGVja19vdXRwdXRfdWgoX19MSU5FX18sIDEpOworICAgIH0KK30KKwogaW50
IG1haW4oKQogewogICAgIHRlc3RfcWYxNigpOwpAQCAtNDg3LDYgKzUzMCw3IEBAIGludCBtYWlu
KCkKICAgICB0ZXN0X3FmX3plcm9fbmVnYXRpdmUoKTsKICAgICB0ZXN0X3FmX2VuY29kaW5nKCk7
CiAgICAgdGVzdF9xZjMyX3RvX3NmX3N1Ym5vcm1hbCgpOworICAgIHRlc3RfcWYxNl9oZl9yb3Vu
ZF90cmlwKCk7CiAgICAgdGVzdF92Y29udl9xZjE2X2Y4KCk7CiAgICAgdGVzdF92Y29udl9mOF9x
ZjE2KCk7CiAKLS0gCjIuMzQuMQoK

