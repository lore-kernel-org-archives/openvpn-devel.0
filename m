Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 83659606A31A
	for <openvpn-devel@archiver.kernel.org>; Sun, 27 Dec 2026 14:25:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=Zhboyt/0;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=mIqh79Hl;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=J4ULpHQN;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=JwIgA22h
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:Date:Sender:To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=K8Y90JnrpYc7d0FlC4PiPTRQcoC1O8EaOkFohC95JjE=; b=Zhboyt/0gSJ+J8rNL64TzAeHFk
	WF7se7bw68/7F5pjxT2xV7r0MsUftnb1AeBNMRpw5pmGThVRpCTEc5MSNnzjpnZWcB0UugU2Ew0Zs
	4xXhKLaZJtgBXeNYyq+DJntgqQW/g5KSPNHuhhvS4lPlA7lVEHBBzZt/Hj83RsvIsa6w=;
Received: from [127.0.0.1] (helo=sfs-ml-1.v29.lw.sourceforge.com)
	by sfs-ml-1.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xhpC1-000000002wC-1Rjm;
	Sun, 27 Dec 2026 14:25:49 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-1.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xhpC0-000000002w4-1L1N
 for openvpn-devel@lists.sourceforge.net;
 Sun, 27 Dec 2026 14:25:48 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:Date:From:Sender:To:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=UwL/TEQ7TppK0oleXF3sTk9pNtN25+rO0JWuy3zPIY8=; b=mIqh79Hl7KTe0b6+Qlj9QyBbmk
 eZOU6zjBdQpduDJOjJ44J/Kw9vSu38O2iMm6MFHdmvliNCAYDSklOMowXwhiTB66sI5JxERKV6/hG
 c7v43NIipBvttiKvwghwrpZdVmoY5ag+eKNL6QsJh7rHqX06E4Aox17Vivh3UudNPOow=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:Date:From:Sender:
 To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=UwL/TEQ7TppK0oleXF3sTk9pNtN25+rO0JWuy3zPIY8=; b=J4ULpHQNl424T4CwQB5rFUhFwe
 DUAtk2f7NMTtNeT9rShCxD8nOndjh0oIugIlPkXpL+JFTbFt/l6uzlliwgZMWEB2y/r1194Q+vJhs
 TtY1QTo7CIycUTeZY7VwJhjvjY6f1Fl374054TkjAUy8CslwjK21CRGQC3CJM0WFfN+8=;
Received: from mail-wm1-f44.google.com ([209.85.128.44])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xhpBz-000000004V8-2kLK for openvpn-devel@lists.sourceforge.net;
 Sun, 27 Dec 2026 14:25:48 +0000
Received: by mail-wm1-f44.google.com with SMTP id
 5b1f17b1804b1-4bdb10988eeso35946385e9.1
 for <openvpn-devel@lists.sourceforge.net>;
 Sun, 27 Dec 2026 06:25:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1798381541; x=1798986341; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=UwL/TEQ7TppK0oleXF3sTk9pNtN25+rO0JWuy3zPIY8=;
 b=JwIgA22h35ECzhMqZJg1ICDVMm3yPYr0yfvfl3YrDnIXuVdANf+dxlyy7avJor6wvk
 AM4zbtKHTUpIdMCwyqawZkLmTpFu4Pvazx+2vLI6ghNywECQsVPqeVAmTzbzOK3VNvHI
 jFGnvMoRUHve3g2mMiJS7Fc8Kkkg2XSCLUj3sAgcRil7g/Kj3J7d3EdQVN87x/hfpAPJ
 UCifKiYNHPz2CmP/GvwYyYV+JYF+OXSpKYOPGEJ0tYNJoJ8PiB+4DVnu9j1X5jag9XxV
 3/8JkJzRxMryNA7y4CwQER5l7k4sKrkvsFBWqspTF+9oTgFzZHIzQygJot0iKlvexGkZ
 EA+w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798381541; x=1798986341;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:date:from:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=UwL/TEQ7TppK0oleXF3sTk9pNtN25+rO0JWuy3zPIY8=;
 b=aEn5U+I5VEAjrZMwvKmSP/LgOEKu0OmRv6CKJM3PCk6uuvpaqBgNl6YRKPTHmbr23Z
 LTFTvrFdPMcNKZ3xmIRQHI+hZtMij0Vvhs7dOSCsYhtFjtVzfzFYl/IsEVJMNcDmJ7iM
 zDtMebY00O9ufzjsWUU4G3ZcGCgasqKdUYFq6KVFIGNing/bGtx++LYXZsap7qQoofZ8
 OdN4uxj4UKnSK3WismLf35V7MdXuDkdTE0DypHn4SbfH8vW5J7c917lNPP7Nn1Q1P1Yu
 Bx3uUZWngeNI+FkBY+oQVj08JNx2/nUca0kcXpMmjpQfTQbVSbpGSL4TpUMDrnERA8oy
 kFFQ==
X-Forwarded-Encrypted: i=1;
 AL+hErEcFCPVgh0iWmAzHA/lUwUWD/TNogeJH6wYk40NMEUuQB1oMigIj3TQ4uCPt2LXS6Gn631Wy+QK2sFZiE8X@lists.sourceforge.net
X-Gm-Message-State: AB4q+uHietSRNlDcdmiXbxfVL8BRF1A39mRD2Jyt7icjNtDQ2t+Xk8yb
 2RQrehIYqDvIjEG2+2d0hRh0ldC3u9UEkCJ1FuXhG44zR95ZVctzu1IQ1VQeW9VUvnHw5Wa1daB
 R4IoGRwtwhC8rr6AT2t5fhF+RaJWsmwvDBrh7IPVMwIzfPpuBx/Aylm/J24DZWzecx2Rz
X-Gm-Gg: AZFdTZf/XiCeQFtsbzzRFxBGcT5GvoSG7XQbNL383fgE418pQbH2+AMpYJyTrlgBgby
 oKlhzJRHfq8PY50YCaXVPr/2CzOyw+DNHQRQeqRIcLVz0cNflDUWjO0/2411uHQvc9ZUd5t2D7u
 bQw1Qa100NhlBJAkSzbMJEN8KxJdqElu7RJ9njxapbP1hK/SuzaCBRtnG4TxQStLBgDLe9qMhL8
 rsq+zBQRhvKpOdfKWceXnaf8MxwCK5LJGXwwkYar7mp0g9dSVj2ELHf1VhdSfORXexd5uCg07/k
 uXc3evOkZZnkW+g2kfGb1ISA0Zeh9EDNtBAT/IN2VqQjul45kc/kj8Wci76RunsPHFhFr9J6R6D
 3ejsCHcysGwSAwVqlNMkGo4OIEVnwSFyRhMTJBmo7nV6DM9vkyGBUEdT2jlzBdVZ4QxAZe04w4E
 2ZzIX6w9MlOOuQp8rAQNgKoNg7uddVGOU5gwL043+gTvd1KFSFVAvyVJI41IVDB1R87NfIJXMCd
 L9aXVvQlH9Olna5BhZV1kRdjQysRVzGmOztvLkOzlkr0xG2xIVNxvXvtt71QHI5Rl5TYy0RhYBV
 5+sIL81QIUZ13AFGP3c8f41tAoweMRK2Hi/3w41aD3U2l0SJN3GhBrOW3AiXMgqyIELVVurc1AD
 pC45TIqKFTmYxL0hDBAYOeyy0zYe8V0du3IjeyGF5ydLpmqU6X8Rc91LXyyRluI33JwvvOkOOiV
 jHxewlTm6kvZpCDuw6xcXGYOGtDjamreGe6nWiEQ==
X-Received: by 2002:a05:600c:c16e:b0:4bb:5345:606b with SMTP id
 5b1f17b1804b1-4bdcf8e49f4mr273910125e9.31.1798381540447; 
 Sun, 27 Dec 2026 06:25:40 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ef7e07b22fsm54106873f8f.44.2026.12.27.06.25.40
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 27 Dec 2026 06:25:40 -0800 (PST)
X-Google-Original-From: =?UTF-8?Q?Camilo_Andr=C3=A9s_Mendoza_Pava_=28Code_Review=29?=
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Sun, 27 Dec 2026 14:25:39 +0000
Auto-Submitted: auto-generated
X-Gerrit-MessageType: comment
X-Gerrit-PatchSet: 3
X-Gerrit-Change-Id: Iaa4d83de0a18a871c188fd717ddb8825f8fdd119
X-Gerrit-Change-Number: 2493
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2493?usp=email>
X-Gerrit-Commit: f4de514121b53cdce4b5b06fa5572ccd76263038
X-Gerrit-Comment-Date: Sun, 27 Dec 2026 14:25:39 +0000
In-Reply-To: <gerrit.1798288143000.Iaa4d83de0a18a871c188fd717ddb8825f8fdd119@gerrit.openvpn.net>
References: <gerrit.1798288143000.Iaa4d83de0a18a871c188fd717ddb8825f8fdd119@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk4Mjg4MTQzMDAwLklhYTRkODNkZTBhMThhODcxYzE4OGZkNzE3ZGRiODgyNWY4ZmRkMTE5QGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <6372f18f1c4a0fe842acdc00ffda03fe359b3ad3-EmailReviewComments-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: 1.0 (+)
X-Headers-End: 1xhpBz-000000004V8-2kLK
Subject: [Openvpn-devel] [XS] Change in openvpn[master]: init: do not
 overflow the remote index with "remote SKIP n"
X-BeenThere: openvpn-devel@lists.sourceforge.net
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: <openvpn-devel.lists.sourceforge.net>
List-Archive: <http://sourceforge.net/mailarchive/forum.php?forum_name=openvpn-devel>
List-Post: <mailto:openvpn-devel@lists.sourceforge.net>
List-Help: <mailto:openvpn-devel-request@lists.sourceforge.net?subject=help>
List-Subscribe: <https://lists.sourceforge.net/lists/listinfo/openvpn-devel>, 
 <mailto:openvpn-devel-request@lists.sourceforge.net?subject=subscribe>
From: =?UTF-8?Q?Camilo_Andr=C3=A9s_Mendoza_Pava_=28Code_Review=29?= via
 Openvpn-devel <openvpn-devel@lists.sourceforge.net>
Reply-To: camilomendoza.dev@outlook.com, arne-openvpn@rfc2549.org,
 selva.nair@gmail.com, openvpn-devel@lists.sourceforge.net
Cc: =?UTF-8?Q?Camilo_Andr=C3=A9s_Mendoza_Pava_=28Code_Review=29?=
 <gerrit@openvpn.net>, openvpn-devel <openvpn-devel@lists.sourceforge.net>,
 Arne Schwabe <arne-openvpn@rfc2549.org>
Content-Type: multipart/mixed; boundary="===============2744686085126568994=="
X-Spam-Status: No, score=-8.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,MISSING_HEADERS,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============2744686085126568994==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="QALGpn/AmLo="; charset=UTF-8

--QALGpn/AmLo=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Attention is currently required from: Arne Schwabe=2E

Camilo Andr=C3=A9s M=
endoza Pava has posted comments on this change by Camilo Andr=C3=A9s Mendoz=
a Pava=2E ( https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2493?usp=3Demail )

=
Change subject: init: do not overflow the remote index with "remote SKIP n"=

=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E


Patch Set=
 3:

Thank you for the review, and for the better form=2E

The commit messa=
ge of patch set 3 has the line "Signed-off-by: Camilo Andres Mendoza Pava",=
 after the Change-Id=2E If you need it in another form, tell me and I will =
upload a new patch set=2E


-- 
To view, visit https://gerrit=2Eopenvpn=2En=
et/c/openvpn/+/2493?usp=3Demail
To unsubscribe, or for help writing mail fi=
lters, visit https://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail

Gerrit-Me=
ssageType: comment
Gerrit-Project: openvpn
Gerrit-Branch: master
Gerrit-Cha=
nge-Id: Iaa4d83de0a18a871c188fd717ddb8825f8fdd119
Gerrit-Change-Number: 249=
3
Gerrit-PatchSet: 3
Gerrit-Owner: Camilo Andr=C3=A9s Mendoza Pava <camilom=
endoza=2Edev@outlook=2Ecom>
Gerrit-Reviewer: Arne Schwabe <arne-openvpn@rfc=
2549=2Eorg>
Gerrit-Reviewer: Selva Nair <selva=2Enair@gmail=2Ecom>
Gerrit-C=
C: openvpn-devel <openvpn-devel@lists=2Esourceforge=2Enet>
Gerrit-Attention=
: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>
Gerrit-Comment-Date: Sun, 27 De=
c 2026 14:25:39 +0000
Gerrit-HasComments: No
Gerrit-Has-Labels: No

--QALGpn/AmLo=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: Arne Schwabe=2E </p>
<p>Camilo Andr=C3=A9s Mendoza Pa=
va has posted comments on this change by Camilo Andr=C3=A9s Mendoza Pava=2E=
</p><p class=3D"blocks" style=3D"white-space: pre-wrap; word-wrap: break-wo=
rd;">Thank you for the review, and for the better form=2E</p><p class=3D"bl=
ocks" style=3D"white-space: pre-wrap; word-wrap: break-word;">The commit me=
ssage of patch set 3 has the line &quot;Signed-off-by: Camilo Andres Mendoz=
a Pava&quot;, after the Change-Id=2E If you need it in another form, tell m=
e and I will upload a new patch set=2E</p><p><a href=3D"https://gerrit=2Eop=
envpn=2Enet/c/openvpn/+/2493?usp=3Demail">View Change</a></p><ul style=3D"l=
ist-style: none; padding: 0;"></ul><p>To view, visit <a href=3D"https://ger=
rit=2Eopenvpn=2Enet/c/openvpn/+/2493?usp=3Demail">change 2493</a>=2E To uns=
ubscribe, or for help writing mail filters, visit <a href=3D"https://gerrit=
=2Eopenvpn=2Enet/settings?usp=3Demail">settings</a>=2E</p><div itemscope it=
emtype=3D"http://schema=2Eorg/EmailMessage"><div itemscope itemprop=3D"acti=
on" itemtype=3D"http://schema=2Eorg/ViewAction"><link itemprop=3D"url" href=
=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2493?usp=3Demail"/><meta ite=
mprop=3D"name" content=3D"View Change"/></div></div>

<div style=3D"display=
:none"> Gerrit-MessageType: comment </div>
<div style=3D"display:none"> Ger=
rit-Project: openvpn </div>
<div style=3D"display:none"> Gerrit-Branch: mas=
ter </div>
<div style=3D"display:none"> Gerrit-Change-Id: Iaa4d83de0a18a871=
c188fd717ddb8825f8fdd119 </div>
<div style=3D"display:none"> Gerrit-Change-=
Number: 2493 </div>
<div style=3D"display:none"> Gerrit-PatchSet: 3 </div>
=
<div style=3D"display:none"> Gerrit-Owner: Camilo Andr=C3=A9s Mendoza Pava =
&lt;camilomendoza=2Edev@outlook=2Ecom&gt; </div>
<div style=3D"display:none=
"> Gerrit-Reviewer: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>
=
<div style=3D"display:none"> Gerrit-Reviewer: Selva Nair &lt;selva=2Enair@g=
mail=2Ecom&gt; </div>
<div style=3D"display:none"> Gerrit-CC: openvpn-devel=
 &lt;openvpn-devel@lists=2Esourceforge=2Enet&gt; </div>
<div style=3D"displ=
ay:none"> Gerrit-Attention: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt;=
 </div>
<div style=3D"display:none"> Gerrit-Comment-Date: Sun, 27 Dec 2026 =
14:25:39 +0000 </div>
<div style=3D"display:none"> Gerrit-HasComments: No <=
/div>
<div style=3D"display:none"> Gerrit-Has-Labels: No </div>

</body></h=
tml>
--QALGpn/AmLo=--


--===============2744686085126568994==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============2744686085126568994==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============2744686085126568994==--

