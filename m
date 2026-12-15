Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EAAFC606A31D
	for <qemu-devel@archiver.kernel.org>; Tue, 15 Dec 2026 04:35:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ezPPRPHP;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=dleXiL4W
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xdKFM-0006UY-Vg; Mon, 14 Dec 2026 23:34:41 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <brian.cain@oss.qualcomm.com>)
 id 1xdKFJ-0006Ti-3c
 for qemu-devel@nongnu.org; Mon, 14 Dec 2026 23:34:37 -0500
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <brian.cain@oss.qualcomm.com>)
 id 1xdKFH-0002Ye-Aw
 for qemu-devel@nongnu.org; Mon, 14 Dec 2026 23:34:36 -0500
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BF3GKXe2763127
 for <qemu-devel@nongnu.org>; Tue, 15 Dec 2026 04:34:32 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:message-id
 :mime-version:subject:to; s=qcppdkim1; bh=EOvTqZHxGJo81Cbdswp9f4
 YJ5UjPOTvU74UL4MB9XyE=; b=ezPPRPHPHJIF7AxS5TYDs20xCw2Q1bTxbx4azf
 4dG9OuqmRsFIgYIYiyQYO+YzlvFEN8h/tOyhaov2emzY1D11f25EBY8s1JJi3mnf
 +2lCN1QmcSqybl3HFoUt0th3PZEejsZZVhXKergZp1r+h313zK6TKQwMz8FNoI3O
 rtBvB+6ws87HPFCrdoZdjeRZ1c2pUwgQkUqyqpMzpQtKdiWCSAYwQFU/ePO2i2Xh
 RzvT+xMFnqhvgY2H/DijfM9VevsgWgUsITjeF8YtCxA3zY5O1TOqY6pODbmGHFBh
 YU4pyO/4s8Xg6eNCqEtOUnLHozVHyACftiLxf+Afhp0XG4yg==
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com
 [74.125.82.200])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjr5s9b5h-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-devel@nongnu.org>; Tue, 15 Dec 2026 04:34:31 +0000 (GMT)
Received: by mail-dy1-f200.google.com with SMTP id
 5a478bee46e88-386a65fca25so392148eec.0
 for <qemu-devel@nongnu.org>; Mon, 14 Dec 2026 20:34:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797309271; x=1797914071; darn=nongnu.org;
 h=content-transfer-encoding:content-type:mime-version:message-id:date
 :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=EOvTqZHxGJo81Cbdswp9f4YJ5UjPOTvU74UL4MB9XyE=;
 b=dleXiL4WJH1elb+tiOinhQp9FtGujSaBAGBmt9C8ySs+gp16UCTW7+xoFW8IA3AEft
 AVqvzESg9OZYfP9pifnMcFw0J/r9+s3C76E+09vNM9N8cL2hSP/psXXmAYcQJeDIWoSS
 iJyrNdGfS5S1fpf/EuIeAIUxoglpzIJUS5WOtn7giJfQtyxXPgoZj7MH9rIu1vENifmX
 tJhmOSP3UZlM3uFRGgOEixeUIM4/cEijzpie5yP+0Mj8aTtbGWTmYiSAxm6ugvK1s0vw
 INj+SX7U7NLLlzWKPpfqQGR2dFNfoKpOFixqsBMf4j+XEvsXxvSCccCwdTN/6vPwGfwW
 RGhw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797309271; x=1797914071;
 h=content-transfer-encoding:content-type:mime-version:message-id:date
 :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=EOvTqZHxGJo81Cbdswp9f4YJ5UjPOTvU74UL4MB9XyE=;
 b=V52dmw2ROgfBNBrSKaHGP8XfYWlP8snR3BMqhOf96fbAN9IObzuFNeI+IZ0j9OkNMi
 bNv4QEB868NViRiuUMsVvhJP2JjBtqeSrdsu1HCPYSw4woQl+zdVibKaWEiiOs9CH5Rd
 MhZaPd06qNjde391ZkVi52RaUDNRGAk8XXvB4yotfA52GGgPqabNi6/b/i6/yjGG0OAk
 ckvuJhijujL2mhyeoCOcoxwzvdCeOPJZEveiCoCqaNgvW1Gy99HGoeFBsq4N4eTXUSBe
 ukEJ7YDymL0h5uyistfbHUALLvhChGnrLiRjNH9lviSLq/CC9mwDPc0namhiENGcRPUj
 Ih4Q==
X-Gm-Message-State: AB4q+uHAR/ow3akeusRH21O9S4whQ9j70m339XCGWFNevNdoE/YJQMj+
 8sJ5o52Ql/Be/XPFkzxWUJvubbIU252LTG9rY/PkQFCfa/z8UajBoGSCwUFjJ7UQGCfsMyVhiPD
 nYCWCre7x1g4KycxR+UiyBt8goJQvwkeoPqkHEVq40+rzcdLmNeNp7xmXs8mFoayPJw==
X-Gm-Gg: AZFdTZfHi10eioEuUwyY/Oq7nwaD6nttwyk4i/KgFE+qqeA+dPuGjKU/tihyH/ceSPB
 BnQYGtkUrRaI1dIRWm1RtQ1pzYSZn9+g4W4L11nY4e6dpFANyiUd6IEUS4TXh65ZGABk6dK+M1E
 H3pQKqSQCOpWDkhbZW2dfJQuWRWo+S0F4CHe/TRYBkxht8UHIVWr1PEFZEvmkFXhpfcgEggsBLH
 SLTrIhWn2tD87a7AVtIQF/DjwDKNKDI3Zhn2qyumICVOC5EwRAvXVq/tT/CSNdjdHV7Y+AMKdM4
 8YRf7OJd09nmr9nEm73J+UIWSkLSFAW0xwtnjwF8CgceG5+q24TaM38uN5hOcof/O9K+bHGZK6k
 ONxYNu3fDIfwpQTwCK0B9k3++Y62pGzCbnMuXkTtsq7GHbxUTfcpzrEn+nWHw8pQGQzQyfNrelB
 ZrIMHufcxWFeq+fohBoURYXg==
X-Received: by 2002:a05:7300:7c04:b0:386:a728:6c11 with SMTP id
 5a478bee46e88-389fc93a7c5mr9712631eec.17.1797309270469; 
 Mon, 14 Dec 2026 20:34:30 -0800 (PST)
X-Received: by 2002:a05:7300:7c04:b0:386:a728:6c11 with SMTP id
 5a478bee46e88-389fc93a7c5mr9712613eec.17.1797309269816; 
 Mon, 14 Dec 2026 20:34:29 -0800 (PST)
Received: from hu-bcain-lv.qualcomm.com (Global_NAT1.qualcomm.com.
 [129.46.96.20]) by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-38a41a65e3bsm1699532eec.25.2026.12.14.20.34.29
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 14 Dec 2026 20:34:29 -0800 (PST)
From: Brian Cain <brian.cain@oss.qualcomm.com>
To: qemu-devel@nongnu.org
Cc: Brian Cain <brian.cain@oss.qualcomm.com>,
 Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>,
 qemu-stable@nongnu.org, Michael Lund <mlund@qti.qualcomm.com>
Subject: [PATCH-for-12.0 v2] target/hexagon: make SSR.CFI writable from v83
Date: Mon, 14 Dec 2026 20:34:28 -0800
Message-Id: <20261215043428.3905386-1-brian.cain@oss.qualcomm.com>
X-Mailer: git-send-email 2.34.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDAxNyBTYWx0ZWRfX0vGUaOK6IiSA
 txwV7iWGuV9Jp++oN0HKP/jDWknIqF/56jix9edk+OCGHeYMF4FXzJn8bRgFOVSlv4Q4u7xRyLJ
 R4KXd1qe2IBxu2dN7ri135s9TejYgcw=
X-Proofpoint-GUID: bAgFOZ-P5IlYUf1dSBSPTQyUk0J8g0gg
X-Authority-Analysis: v=2.4 cv=N8S8hG9B c=1 sm=1 tr=0 ts=6b20c357 cx=c_pps
 a=PfFC4Oe2JQzmKTvty2cRDw==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=69wJf7TsAAAA:8 a=EUspDBNiAAAA:8 a=lJYXmvEfkUnNybqJCKEA:9 a=QEXdDO2ut3YA:10
 a=6Ab_bkdmUrQuMsNx7PHu:22 a=Fg1AiH1G6rFz08G2ETeA:22
X-Proofpoint-ORIG-GUID: bAgFOZ-P5IlYUf1dSBSPTQyUk0J8g0gg
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDAxNyBTYWx0ZWRfX025e4evFUx3q
 KMSerQUZCvpSMLFgv+mUTQK/Qnd6/ci4ZenQ72nLSrm4hbO3VBxvMQwJ20MHwahudEQX8fLTRBp
 PQQY2gRCit419hmqYrb8BDdUOcgdpx9Z1Z1P4a/kXwbM8WazFvClYUl3TxvvXukQgj9pcPE0a6D
 HxSXML/sEb9g9aBFniD+cRbbQTo5n5L+fRZ2duR7XbfjwDwP9B+/aFIOheAVsQORKsLpzVO+4Fg
 6Jj/fpqEYKgqxEh5VDDIuX8ysmUNXOG99je3eHW2Jox/YtAr/hCB6UedKQIIUHZ8ajyy/N64z5i
 VEVKd02jGgQdJo+b3emN08FwgEDn+H8vtqQ+/npZ7zFSx1JhGbljNXLnkX+L5ebZ/AKhpx5TGMx
 HgQcRB3HRS7+glMG5YF9riXvacRk7g4bK3Ac+PBLoNXVykpNym5BLYcdEP1aJUIW3q3plHazYus
 bblzTiZMHh+jqriJCBQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 phishscore=0 adultscore=0 clxscore=1015 impostorscore=0
 lowpriorityscore=0 bulkscore=0 malwarescore=0 spamscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150017
Received-SPF: pass client-ip=205.220.180.131;
 envelope-from=brian.cain@oss.qualcomm.com; helo=mx0b-0031df01.pphosted.com
X-Spam_score_int: -27
X-Spam_score: -2.8
X-Spam_bar: --
X-Spam_report: (-2.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=unavailable autolearn_force=no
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

U1NSLkNGSSBpcyBhIHJlYWQvd3JpdGUgYml0IHN0YXJ0aW5nIHdpdGggdjgzLCBidXQgdGhlIFNT
UiB3cml0ZSBtYXNrIHdhcwpzZXQgdG8gaW1tdXRhYmxlLgoKV2hlbiBhIGd1ZXN0IE9TIHJlc3Rv
cmVkIHRoZSBTU1Igb2YgYW4gaW5jb21pbmcgdGhyZWFkIHdpdGggQ0ZJIGJpdCBjbGVhcmVkLAp0
aGUgd3JpdGUgd2FzIGRyb3BwZWQgYW5kIHRoZSBzdGFsZSBDRkk9MSBvZiB0aGUgaW50ZXJydXB0
ZWQgdGhyZWFkIHdhcyBrZXB0LgpBIGxhdGVyIHJ0ZSB0aGVuIHJlc3RvcmVkIHRoYXQgc3RhdGUg
YW5kIHJhaXNlZCBhIHNwdXJpb3VzIENGSSBleGNlcHRpb24uCgpBbGxvdyBndWVzdCB3cml0ZXMg
dG8gU1NSLkNGSSBmb3IgdjgzIGFuZCBsYXRlci4gIEFsc28gbWFrZSBydGUgdGFrZQp0aGUgQ0ZJ
IHN0YXRlIGZyb20gdGhlIFNTUiB2YWx1ZSB3cml0dGVuIGJ5IHRoZSBzYW1lIHBhY2tldC4KCkZp
eGVzOiBlMzU4NjdiOWNhNTcgKCJ0YXJnZXQvaGV4YWdvbjogaW1wbGVtZW50IGNvbnRyb2wgZmxv
dyBpbnRlZ3JpdHkgKENGSSkiKQpDYzogcWVtdS1zdGFibGVAbm9uZ251Lm9yZwpTdWdnZXN0ZWQt
Ynk6IE1pY2hhZWwgTHVuZCA8bWx1bmRAcXRpLnF1YWxjb21tLmNvbT4KU2lnbmVkLW9mZi1ieTog
QnJpYW4gQ2FpbiA8YnJpYW4uY2FpbkBvc3MucXVhbGNvbW0uY29tPgotLS0KIHRhcmdldC9oZXhh
Z29uL2dlbl90Y2dfc3lzLmggfCA3ICsrKysrLS0KIHRhcmdldC9oZXhhZ29uL2dlbnB0ci5jICAg
ICAgfCAzICsrKwogMiBmaWxlcyBjaGFuZ2VkLCA4IGluc2VydGlvbnMoKyksIDIgZGVsZXRpb25z
KC0pCgpkaWZmIC0tZ2l0IGEvdGFyZ2V0L2hleGFnb24vZ2VuX3RjZ19zeXMuaCBiL3RhcmdldC9o
ZXhhZ29uL2dlbl90Y2dfc3lzLmgKaW5kZXggYTNmMDdiZDQ3YjkuLjc3YThhMzU5ZTE1IDEwMDY0
NAotLS0gYS90YXJnZXQvaGV4YWdvbi9nZW5fdGNnX3N5cy5oCisrKyBiL3RhcmdldC9oZXhhZ29u
L2dlbl90Y2dfc3lzLmgKQEAgLTEzNiwxMCArMTM2LDEzIEBACiAgICAgZG8geyBcCiAgICAgICAg
IFRDR3ZfaTMyIGNmaSA9IHRjZ190ZW1wX25ld19pMzIoKTsgXAogICAgICAgICBUQ0d2X2kzMiBu
ZXdfc3NyID0gdGNnX3RlbXBfbmV3X2kzMigpOyBcCi0gICAgICAgIHRjZ19nZW5fZXh0cmFjdF9p
MzIoY2ZpLCBoZXhfdF9zcmVnW0hFWF9TUkVHX1NTUl0sIFwKKyAgICAgICAgLyogQSB3cml0ZSB0
byBTU1IgaW4gdGhlIHJ0ZSBwYWNrZXQgZGV0ZXJtaW5lcyB0aGUgcmVzdG9yZWQgQ0ZJICovIFwK
KyAgICAgICAgVENHdl9pMzIgY3VyX3NzciA9IGN0eC0+dF9zcmVnX25ld192YWx1ZVtIRVhfU1JF
R19TU1JdID8gXAorICAgICAgICAgICAgY3R4LT50X3NyZWdfbmV3X3ZhbHVlW0hFWF9TUkVHX1NT
Ul0gOiBoZXhfdF9zcmVnW0hFWF9TUkVHX1NTUl07IFwKKyAgICAgICAgdGNnX2dlbl9leHRyYWN0
X2kzMihjZmksIGN1cl9zc3IsIFwKICAgICAgICAgICAgICAgICAgICAgICAgICAgICByZWdfZmll
bGRfaW5mb1tTU1JfQ0ZJXS5vZmZzZXQsIDEpOyBcCiAgICAgICAgIGZTRVRfQ0ZJKGNmaSk7IFwK
LSAgICAgICAgdGNnX2dlbl9kZXBvc2l0X3RsKG5ld19zc3IsIGhleF90X3NyZWdbSEVYX1NSRUdf
U1NSXSwgXAorICAgICAgICB0Y2dfZ2VuX2RlcG9zaXRfdGwobmV3X3NzciwgY3VyX3NzciwgXAog
ICAgICAgICAgICAgICAgICAgICAgICAgICAgdGNnX2NvbnN0YW50X3RsKDApLCBcCiAgICAgICAg
ICAgICAgICAgICAgICAgICAgICByZWdfZmllbGRfaW5mb1tTU1JfRVhdLm9mZnNldCwgXAogICAg
ICAgICAgICAgICAgICAgICAgICAgICAgcmVnX2ZpZWxkX2luZm9bU1NSX0VYXS53aWR0aCk7IFwK
ZGlmZiAtLWdpdCBhL3RhcmdldC9oZXhhZ29uL2dlbnB0ci5jIGIvdGFyZ2V0L2hleGFnb24vZ2Vu
cHRyLmMKaW5kZXggOTBiNzFlYmMwMTYuLmI1N2U5NzBkM2UzIDEwMDY0NAotLS0gYS90YXJnZXQv
aGV4YWdvbi9nZW5wdHIuYworKysgYi90YXJnZXQvaGV4YWdvbi9nZW5wdHIuYwpAQCAtMjk5LDYg
KzI5OSw5IEBAIHN0YXRpYyB2b2lkIGdlbl9sb2dfc3JlZ193cml0ZShEaXNhc0NvbnRleHQgKmN0
eCwgaW50IHJudW0sIFRDR3ZfaTMyIHZhbCkKIHsKICAgICB1aW50MzJfdCByZWdfbWFzayA9IHNy
ZWdfaW1tdXRfbWFza3Nbcm51bV07CiAKKyAgICBpZiAocm51bSA9PSBIRVhfU1JFR19TU1IgJiYg
Y3R4LT5oZXhfZGVmLT5oZXhfdmVyc2lvbiA+PSBIRVhfVkVSX1Y4MykgeworICAgICAgICByZWdf
bWFzayAmPSB+KDF1IDw8IHJlZ19maWVsZF9pbmZvW1NTUl9DRkldLm9mZnNldCk7CisgICAgfQog
ICAgIGlmIChybnVtID09IEhFWF9TUkVHX01PREVDVEwgfHwgcm51bSA9PSBIRVhfU1JFR19TWVND
RkcpIHsKICAgICAgICAgdHJhbnNsYXRvcl9pb19zdGFydCgmY3R4LT5iYXNlKTsKICAgICB9Ci0t
IAoyLjM0LjEKCg==

