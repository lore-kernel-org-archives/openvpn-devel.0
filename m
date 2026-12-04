Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8C73B606A322
	for <openvpn-devel@archiver.kernel.org>; Fri,  4 Dec 2026 13:06:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=byVt2/0+;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=KkPDwcNG;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=crkpf/fJ;
	dkim=neutral header.d=hchs.de header.i=@hchs.de header.a=rsa-sha256 header.s=Y201332 header.b=B+0g06Ua
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Reply-To:From:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:Subject:To:
	MIME-Version:Date:Message-ID:Sender:Cc:Content-Transfer-Encoding:Content-ID:
	Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
	:Resent-Message-ID:In-Reply-To:References:List-Unsubscribe-Post:List-Owner;
	bh=q6/OOnl5iQu2QG3Or3oq3VeEZMv+RGHaPPxS8s382lI=; b=byVt2/0+1MKi0iZsGClPAjZ5A4
	luXaoyI6qK+uYd9yhpGY/sgThM4R4oaht7l8J4rMMMk7AaDeFFaO9CaDihzgaSyztXn/bOunPs1e9
	7stJ44aeD61N4TEVKBO2Pt35YPJuCQFgqQ5BhjZISqx2EhuGg8WPpiMzVzYgkCK4V384=;
Received: from [127.0.0.1] (helo=sfs-ml-3.v29.lw.sourceforge.com)
	by sfs-ml-3.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xZSzC-000000003WF-2KjE;
	Fri, 04 Dec 2026 13:06:02 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-3.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <carlos@hchs.de>) id 1xZSz9-000000003Vu-19Zv
 for openvpn-devel@lists.sourceforge.net;
 Fri, 04 Dec 2026 13:05:59 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Subject:From:To:MIME-Version:Date:
 Message-ID:Sender:Reply-To:Cc:Content-Transfer-Encoding:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:In-Reply-To:References:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=D+Ys/6Ko/CIIwTDPzktFGx/DdOFfkBMuXgukW+jVh3E=; b=KkPDwcNGZOlWRbpsqwiLH6ZZPh
 TYnnm4yvnrBHOmIbcB1PGv/eHxXKAFOr4HUcb2jQsZz16U7e/DL/SLk65OXlZcvpWlrgFZSWzKD7m
 sLhMX15GKrW+A2MGDaFHd9lP58fSIiHMEXR6FOL7Mr/7qWOeo8m+xJhozJsVwkTyznoo=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Subject:From:To:MIME-Version:Date:Message-ID:Sender:Reply-To
 :Cc:Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
 Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:
 References:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=D+Ys/6Ko/CIIwTDPzktFGx/DdOFfkBMuXgukW+jVh3E=; b=crkpf/fJwYR80Hvm5G8tiFOWDz
 uEb+bLgGRmNSSQ3MsTysIKiYqj/wcalTsSA1kZiMY486uLYB8CiDPK/KC1thW91pfe8o+bnZYjCgv
 XjNAe9BCSWjUu5YPQLFgNtYjXYyuSEZjfrHAadqCdwEjjAGaf/ebL1N9mkWZaqv+JUuA=;
Received: from mailproxy2send.hchs.de ([82.153.225.61])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES256-GCM-SHA384:256) (Exim 4.100.1)
 id 1xZSz6-000000001qD-1T85 for openvpn-devel@lists.sourceforge.net;
 Fri, 04 Dec 2026 13:05:59 +0000
Received: from ASSP.nospam (localhost [127.0.0.1])
 by mailproxy2send.hchs.de (Postfix) with ESMTP id 7762D111B112
 for <openvpn-devel@lists.sourceforge.net>;
 Fri, 04 Dec 2026 13:49:49 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=hchs.de; h=
 Message-ID:From:Date:To:Cc; s=Y201332; bh=D+Ys/6Ko/CIIwTDPzktFGx
 /DdOFfkBMuXgukW+jVh3E=; b=B+0g06UaShEJNVNXn16LA7lLpOBF8n0Jn5h4JQ
 9lQNPniWsfz2lk8CSjsYPZKnETTKpu6+c+KYRyvULs4dU38RD6ZBBmlStvh1M+EW
 SndkaEKIfVLxC43tx2rl3IHtlj0tgSCy0DYSuf87WOu+21HkgWxi/VdK3/uDhD5j
 AiKAs=
X-Assp-Version: 2.8.1(24340) on ASSP.nospam
X-Assp-ID: ASSP.nospam assp88589-02811
X-Assp-Session: 7F2DAE763C58 (mail 1)
X-Assp-Envelope-From: carlos@hchs.de
X-Assp-Intended-For: openvpn-devel@lists.sourceforge.net
X-Assp-Client-TLS: yes
Received: from unknown ([fd2b:1048:60dd:120c:9c8d:41ff:fe36:7ef0]
 helo=mail.ip-mobilphone.net) by ASSP.nospam with SMTPS(TLSv1_3
 TLS_AES_256_GCM_SHA384) (2.8.1); 4 Dec 2026 13:49:48 +0100
Received: from [192.168.254.11] (unknown [192.168.254.11])
 by mail.ip-mobilphone.net (Postfix) with ESMTPSA id 26EEE4FBCED;
 Fri, 04 Dec 2026 13:49:47 +0100 (CET)
Message-ID: <sig.17989adbb3.a9fa58de-0052-4d61-8e52-a1e20a8b47bf@hchs.de>
Date: Fri, 4 Dec 2026 13:49:45 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
To: openvpn-devel@lists.sourceforge.net
Content-Language: en-US
Autocrypt: addr=carlos@hchs.de; keydata=
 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
Organization: HCHS.de
X-Spam-Score: 1.4 (+)
X-Headers-End: 1xZSz6-000000001qD-1T85
Subject: [Openvpn-devel] =?utf-8?q?=5BRFC=5D_Protocol_Independent_Header_C?=
 =?utf-8?q?ompression_=28PIhC=29_=E2=80=93_=7E45=25_header_reduction?=
X-BeenThere: openvpn-devel@lists.sourceforge.net
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: <openvpn-devel.lists.sourceforge.net>
List-Archive: <http://sourceforge.net/mailarchive/forum.php?forum_name=openvpn-devel>
List-Post: <mailto:openvpn-devel@lists.sourceforge.net>
List-Help: <mailto:openvpn-devel-request@lists.sourceforge.net?subject=help>
List-Subscribe: <https://lists.sourceforge.net/lists/listinfo/openvpn-devel>, 
 <mailto:openvpn-devel-request@lists.sourceforge.net?subject=subscribe>
From: Hans Carlos Hofmann via Openvpn-devel
 <openvpn-devel@lists.sourceforge.net>
Reply-To: Hans Carlos Hofmann <carlos@hchs.de>
Content-Type: multipart/mixed; boundary="===============2434617803486103308=="
X-Spam-Status: No, score=-10.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FORGED_MUA_MOZILLA,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This is an OpenPGP/MIME signed message (RFC 4880 and 3156)
--===============2434617803486103308==
Content-Language: en-US
Content-Type: multipart/signed; micalg=pgp-sha256;
 protocol="application/pgp-signature";
 boundary="------------YhnmPckbMRwijRei0ptZ0Dj0"

This is an OpenPGP/MIME signed message (RFC 4880 and 3156)
--------------YhnmPckbMRwijRei0ptZ0Dj0
Content-Type: multipart/mixed; boundary="------------ZrGc8ffVN8ANmgKnO2rDWXRj";
 protected-headers="v1"; hp="clear"
Message-ID: <a9fa58de-0052-4d61-8e52-a1e20a8b47bf@hchs.de>
Date: Fri, 4 Dec 2026 13:49:45 +0100
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
To: openvpn-devel@lists.sourceforge.net
Content-Language: en-US
From: Hans Carlos Hofmann <carlos@hchs.de>
Subject: =?UTF-8?Q?=5BRFC=5D_Protocol_Independent_Header_Compression_=28PIhC?=
 =?UTF-8?B?KSDigJMgfjQ1JSBoZWFkZXIgcmVkdWN0aW9u?=
Autocrypt: addr=carlos@hchs.de; keydata=
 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
Organization: HCHS.de
Disposition-Notification-To: Hans Carlos Hofmann <carlos@hchs.de>

--------------ZrGc8ffVN8ANmgKnO2rDWXRj
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: base64

SGkgT3BlblZQTiBkZXZlbG9wZXJzLA0KDQpJIHdvdWxkIGxpa2UgdG8gcHJvcG9zZSBhbmQg
c2hhcmUgYSBsaWdodHdlaWdodCwgcHJvdG9jb2wtaW5kZXBlbmRlbnQgaGVhZGVyDQpjb21w
cmVzc2lvbiBhbGdvcml0aG0gY2FsbGVkIFBJaEMgKFByb3RvY29sIEluZGVwZW5kZW50IEhl
YWRlciBDb21wcmVzc2lvbikNCmZvciBwb3RlbnRpYWwgZXZhbHVhdGlvbiBpbiBPcGVuVlBO
IChlc3BlY2lhbGx5IGZvciBiYW5kd2lkdGgtY29uc3RyYWluZWQNCmxpbmtzLCBUQVAvVFVO
IHNldHVwcywgYW5kIGVtYmVkZGVkL0lvVCBkZXZpY2VzKS4NCg0KMS4gTW90aXZhdGlvbiAm
IENvcmUgSWRlYQ0KVW5saWtlIHRyYWRpdGlvbmFsIGhlYWRlciBjb21wcmVzc2lvbiBzY2hl
bWVzIChsaWtlIFZKIG9yIFJPSEMpIHRoYXQgcmVxdWlyZQ0KcHJvdG9jb2wtc3BlY2lmaWMg
c3RhdGUgbWFjaGluZXMgZm9yIElQdjQsIElQdjYsIFRDUCwgb3IgVURQLCBQSWhDIG9wZXJh
dGVzDQplbnRpcmVseSBwcm90b2NvbC1hZ25vc3RpY2FsbHkgb24gdGhlIGZpcnN0IE4gYnl0
ZXMgb2YgYW55IGZyYW1lIChkZWZhdWx0Og0KMTAwIGJ5dGVzKS4NCg0KLSBCb3RoIGVuY29k
ZXIgKFBJQykgYW5kIGRlY29kZXIgKFBJRCkgbWFpbnRhaW4gYW4gaWRlbnRpY2FsIHJpbmcg
YnVmZmVyDQogwqAgb2YgdGhlIGxhc3QgNjQgcGFja2V0IGhlYWRlcnMgKDYuNCBLQiBzdGF0
aWMgZm9vdHByaW50LCB6ZXJvIA0KaGVhcC9tYWxsb2MpLg0KLSBGb3IgYW4gaW5jb21pbmcg
cGFja2V0LCB0aGUgZW5jb2RlciBzZWxlY3RzIHRoZSBiZXN0LW1hdGNoaW5nIGhpc3RvcnkN
CiDCoCBlbnRyeSBhbmQgZHluYW1pY2FsbHkgY29tcHV0ZXMgdXAgdG8gNCBzaW1pbGFyaXR5
IGNvbnNlbnN1cyBsZXZlbHMgdXNpbmcNCiDCoCA2NC1iaXQgYml0bWFza3MuDQotIEJ5dGVz
IG1hdGNoaW5nIHRoZSBjb25zZW5zdXMgYWNyb3NzIHRoZSBzZWxlY3RlZCBoaXN0b3J5IHN1
YnNldCBhcmUNCiDCoCBvbWl0dGVkIGltcGxpY2l0bHk7IHZhcnlpbmcgaGVhZGVyIGZpZWxk
cyBhbmQgdW5leHBlY3RlZCBkZXZpYXRpb25zIGFyZQ0KIMKgIGVuY29kZWQgdmlhIGNvbXBh
Y3QgMS1ieXRlIGRlc2NyaXB0b3JzICgzLWJpdCBsaXRlcmFsIGNvdW50ICsgNS1iaXQNCiDC
oCByZWd1bGFyIGNvdW50LCBwbHVzIDB4MDAvMHhGRiBmYXN0LXBhdGggdGVybWluYXRvcnMp
Lg0KLSBVbmNvbXByZXNzZWQgcGF5bG9hZCBieXRlcyBhcmUgYXBwZW5kZWQgdW50b3VjaGVk
Lg0KDQoyLiBTZWN1cml0eSBBc3BlY3QgKFZPUkFDTEUpDQpCZWNhdXNlIFBJaEMgc3RyaWN0
bHkgY29tcHJlc3NlcyB0aGUgb3V0ZXIvaW5uZXIgaGVhZGVyIHdpbmRvdyBhbmQgbGVhdmVz
DQplbmNyeXB0ZWQgb3IgYXBwbGljYXRpb24gcGF5bG9hZHMgY29tcGxldGVseSB1bnRvdWNo
ZWQsIGl0IGF2b2lkcyB0aGUNCnBheWxvYWQtbGVuZ3RoIHNpZGUtY2hhbm5lbCBpc3N1ZXMg
KHN1Y2ggYXMgVk9SQUNMRSkgYXNzb2NpYXRlZCB3aXRoDQpnZW5lcmFsLXB1cnBvc2Ugc3Ry
ZWFtIGNvbXByZXNzaW9uIChMWk8vTFo0KS4NCg0KMy4gQmVuY2htYXJrIFJlc3VsdHMNClRl
c3RlZCBhZ2FpbnN0IGEgcmVhbC13b3JsZCBjYXB0dXJlIG9mIDE1NCwwNzcgcGFja2V0cyAo
ZXZhbHVhdGVkIG9uIHRoZQ0KZmlyc3QgfjEwMCBieXRlcyBwZXIgZnJhbWUpOg0KLSBUb3Rh
bCBpbnB1dDrCoCDCoCDCoCAxNSwxNTEsODA0IGJ5dGVzDQotIENvbXByZXNzZWQgc2l6ZTrC
oCDCoDgsMjQ1LDkwNSBieXRlcw0KLSBUb3RhbCBzYXZlZDrCoCDCoCDCoCDCoDYsOTA1LDg5
OSBieXRlcyAoNDUuNiUgcmVkdWN0aW9uLCB+NDQuODIgYnl0ZXMvcGFja2V0KQ0KLSBSZWNv
bnN0cnVjdGlvbjrCoCDCoDEwMCUgbG9zc2xlc3MgKDAgZGVjb21wcmVzc2lvbiBtaXNtYXRj
aGVzKQ0KDQo0LiBUcmFuc3BvcnQgU3luY2hyb25pemF0aW9uIE5vdGUNClNpbmNlIGVuY29k
ZXIgYW5kIGRlY29kZXIgc3RhdGVzIG11c3Qgc3RheSBzeW5jaHJvbml6ZWQsIFBJaEMgd29y
a3Mgb3V0IG9mDQp0aGUgYm94IG92ZXIgcmVsaWFibGUgdHJhbnNwb3J0cyAoZS5nLiwgT3Bl
blZQTiBvdmVyIFRDUCkgb3Igd2hlbiBjb3VwbGVkDQp3aXRoIGV4cGxpY2l0IHN0YXRlLXVw
ZGF0ZSBhY2tub3dsZWRnbWVudHMgLyBwYWNrZXQtSUQgdHJhY2tpbmcgb3ZlciBVRFAuDQoN
CkkgaGF2ZSBhIGNsZWFuLCBkZXBlbmRlbmN5LWZyZWUgQzExIGltcGxlbWVudGF0aW9uIChv
cmlnaW5hbGx5IGRldmVsb3BlZA0KYW5kIHRlc3RlZCBvbiBMaW51eCBmb3IgYW4gRVNQMzIg
QXBwbGljYXRpb24pIHJlYWR5IHRvIHNoYXJlOg0KW2h0dHBzOi8vZ2l0aHViLmNvbS9jYXJs
b3M2Mi9Qcm90b2NvbC1JbmRlcGVuZGVudC1IZWFkZXItQ29tcHJlc3Npb24NCg0KDQpXb3Vs
ZCB0aGVyZSBiZSBpbnRlcmVzdCBpbiBleHBsb3JpbmcgUEloQyBhcyBhbiBvcHRpb25hbCBo
ZWFkZXItb25seQ0KY29tcHJlc3Npb24gbW9kdWxlIG9yIHBsdWdpbiBmb3IgT3BlblZQTj8g
RmVlZGJhY2sgYW5kIGNyaXRpcXVlIG9uIHRoZQ0KZGVzaWduIGFyZSB2ZXJ5IHdlbGNvbWUu
DQoNCkJlc3QgcmVnYXJkcw0KSGFucyBDYXJsb3MgSG9mbWFubg0KDQo=

--------------ZrGc8ffVN8ANmgKnO2rDWXRj--

--------------YhnmPckbMRwijRei0ptZ0Dj0
Content-Type: application/pgp-signature; name="OpenPGP_signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="OpenPGP_signature.asc"

-----BEGIN PGP SIGNATURE-----

wsF5BAABCAAjFiEEbFSw+0aYa7yt0ZDJhcESm94n/+0FAmsStuoFAwAAAAAACgkQhcESm94n/+0d
Wg//aYZRiJxQCzCLXT4XyBcmSQ4zL6FdkS50dgYzRG7Mt7vr9OJK3JdFKgzC5wwxDsu1wo2EtB1m
iDSPfFsK9Tb/nc2tXPNJd11NDxuxIe1Igdu+M6TpdH/xmD4Fwvf78Ga/DKulxI96y5BgnmTYdt8G
/UvHlUaSbT7rm/wRldfFab23N8lp5SeK6+owSRMDB3YHsMqHwrPRZrjvLXo8aUmwJHZeO0+4bpuq
N9lZDgE4yJaU2qEncEflX5jPEFdmhwaXJYiRYSX7pWssYDafFAoY/uWJWkCf56bkIICzKwMOyyPg
hNNWzJ6dkzaAhanoGpx5zB3nTefprY94c83Nyyqi1eNx+eSNiIfcMts1Db323lacIDN3BF32wv3M
MSykIEOECaBN3miydcEQniFNVcpzBOw75hVh5lFOHhCbzB/ZCu/NaYa8lpIhhivO31FFrw3vLXHE
bfPvArJHloDV8X0pbFQxxb9Vf6iWnB0iJ7QFXwjEV/2W+A9yazKi3efubwL3q5DWAMzm95GOhj9A
r7LnXdzTFNEKmFDWS/1Umok3M9mKHCDzDDkR75ggxbZudu35jwMAILjkRiOprvgH3yowxqdJnkf0
wiaqwmnmUybIVmW5AS+Nc6FF8dL34M2HyxcDlUUOzcdmKmYZh0hC5S7Z27zdN2/GoDBVJnK6HwG9
E0A=
=FmvN
-----END PGP SIGNATURE-----

--------------YhnmPckbMRwijRei0ptZ0Dj0--


--===============2434617803486103308==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============2434617803486103308==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============2434617803486103308==--

