Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5C625606A31F
	for <openvpn-devel@archiver.kernel.org>; Wed, 30 Dec 2026 16:06:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=YtB5l4LJ;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=NRmCBHwg;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=P14ZzUv8;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=bp832+tr
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=CVl6XjlnqrcmfQ6Iog0Qbh6sog7HZAxqfw2Klv+pZcg=; b=YtB5l4LJ4Bj4dmq+6OEX9ZLR7b
	FDEbLsB3HNYts87HCa/b83U8zbziGqQKxtk1HvSWSPZvxisWjjVLkkr5KP20cAOVUrCLqhECapBze
	g6O7Fh5L0CnzJVJAkU3zmgixD3EGZPwuFjuXjKPTwOGUSouexA0TyEkp1qHv8sNinbQM=;
Received: from [127.0.0.1] (helo=sfs-ml-2.v29.lw.sourceforge.com)
	by sfs-ml-2.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xiwCV-000000005AP-2LTy;
	Wed, 30 Dec 2026 16:06:55 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-2.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xiwCP-0000000059t-2c13
 for openvpn-devel@lists.sourceforge.net;
 Wed, 30 Dec 2026 16:06:49 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:To:Date:From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=f/RIb3p9Sz/w+2YS4dLjgUPSfUdbZ3I3/kvqF3TW7fE=; b=NRmCBHwgen0WtKOBff//GrmmMl
 5n0G66I0Jf1mlu3lH8ru3KT4k6Ne61ofBqm/DWRpQR3zzr/xhiLY35CWbfMRMNpy8jxT0WDuOt2Ef
 Yl4MAydnrBuJwRhXdILFQweXkHEaVZKzXoL+mDMbRuB50LmefTIGicrY1qnD8TNzjRhM=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:To:Date:From:
 Sender:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=f/RIb3p9Sz/w+2YS4dLjgUPSfUdbZ3I3/kvqF3TW7fE=; b=P14ZzUv8LJDrzgpPpawmPqtpfm
 e/K4LytTcjghoycelB5eBv7Bs9KLf0YqfxRZFXbX0pi075LHh7wvbqaBHPnNzOcUWnNatI7ps6scv
 xSBpms60Ar9gSP3gk20GpsrztO59Oz97NoUGJsOAGVtwQRwwr3O8pEQ6xJPgHKkjIEfE=;
Received: from mail-wr1-f51.google.com ([209.85.221.51])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xiwCO-000000006Ui-127k for openvpn-devel@lists.sourceforge.net;
 Wed, 30 Dec 2026 16:06:49 +0000
Received: by mail-wr1-f51.google.com with SMTP id
 ffacd0b85a97d-4f16b07fb09so1930369f8f.3
 for <openvpn-devel@lists.sourceforge.net>;
 Wed, 30 Dec 2026 08:06:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1798646802; x=1799251602; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=f/RIb3p9Sz/w+2YS4dLjgUPSfUdbZ3I3/kvqF3TW7fE=;
 b=bp832+trZDMIDrB3CqXwy0nRhOp7GJkp3k/INIbnAUCMsAXHh5/1JiR3PdbrUj32Ll
 yDXhn5fFxn1dgNME9LiUUdT0cHSUKsRNd+eOoFo1rmV9Dn9FufXj/wOe1Nwbe+h9cDx6
 qvXDY0RAm0WvNI5nxSpp71uz/Zih8fGHpjjtLkOb40ASnI3OQoCKtKhjuisUnYegVyw3
 1RiPLvV84zW1xinTWP+UxDqw0YSnhO0sa05CiHOw3k+pCSOLo2hMRtozG3iRxavseGE0
 NrTUi5uBwSoCSH+Mu85AxJHEzsKTQxyoZxrEl4o3ZpLRsB14sgWj6At7Jf5wntWV+zVK
 STcw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798646802; x=1799251602;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=f/RIb3p9Sz/w+2YS4dLjgUPSfUdbZ3I3/kvqF3TW7fE=;
 b=AvAOQ15h7zOhTOx7rhLvjxVxJGAeQPF958aTZ/TL2hdDQb4o+SuMLM8d0ti2M+LeAY
 Ztcqkea5qwLknLJ1B4PqI5SHGY7Ao7VVMYtGmqwg1ejTRR62Q87yTfFQI4kXuBJt4sBG
 atfONeyldwgqlkYSW30dQbUy/kfOe6PW9aSclL02BP5ojrlqNJYPOR+mtfuWgKKUdh1B
 SxdRTTaoSz6y/ovbWQO1ZSNSQCvRBDvQSkwLQCq8yqEbsc5cPsl20N6z91OTapzrVs1O
 pOapFUnTkJ/bN/SQtDAqXH8c29pq8VPPehf+C5Ow8NLKWUOvbY6cSbX5ubffDfJFIDQ3
 X1Ew==
X-Forwarded-Encrypted: i=1;
 AL+hErF/vxEsJmO4nsGUD3uH9uhaiUd3byT7ra3Z4FQzdgmkUyt8bYod1FChqX/eNM/Pj22oH1kYPWKCDBg+24G1@lists.sourceforge.net
X-Gm-Message-State: AB4q+uGIFD5BfDXcMbTgTbRpm8XwrVzg5iPshqGLzhTYcLT/63U4pLgZ
 rGULiWqhyyOLTPcjG4sk0UXikWGS5jonSy81Njv+0sGyliX1dLkmR7NksuL1uUBzx4dqPv7oyAI
 jPY8m9x7OByfisXdpNkr4QRA79iFwlrDkk8yDRolYLHyhE3aUZFTZcMYZCVrD+AzMoc9X4W6Ybd
 dDByZZyw==
X-Gm-Gg: AZFdTZcudqqDf1bX5xFqJnE7cVA1Y+Mld+VNCMp9ATc/jOaXA0Zc4F/YHYjU1nKSjBl
 rcnx7Riov3DNeIZpiIa/ER9pHoNJRZ0wGQI2pEdEfzwTNniUwVKN5eXuXS9Hru0Rt8/yEf8/DF9
 y2PKzgfNwLzsH29OPFz9PYJuIfwVOytIqRQ1CwCJYxUuh+adaupsKq8735ZaP+BdlWKpJHDlxIr
 SCaEKvrKDn2VeoEXkht/EK3PXtK4pu+3HUBqOOGaLuDatksBxsgw92dZDXx0DJNzaiS7+o3HFH5
 QwCVmNz+jeLRBdh9IjecWlEJNosKfqapU3rJlHyRZfJLNlMvWQqnS6NXx245pdrRlTDM8oE+Ur1
 wnuSuv0f5VJmIU0FdlK9wBcz/3Gvvkff4C9kJeiPmesi+cjxl7qkxhIWQ0I91Wsb5bCU2JW4XLT
 Ie72KfgNw1s0NEw8AfQzpHOmRP0ai/JR9aIvWbj2Ek29S2eOpHprFgC/yYG795Hm8XeCg/US4tm
 z6ILkPPlqBSQJYMc6LJ9ISBmHrfUkaBhg3ae6dbAHfRNbFDj9m707HJKjpHdUxDKY2j3HZSx8EY
 IKVEkQaIbho1LaJJkkbJCzPzMyPDzRUNR3biGUuhaUTw55m+S9FFs6z9P31ydcOJvxkenRTsxz+
 l8Niq4ehNMaPwaTNCnP0U/Zjfisw5YYGLD62rZ4kw/oOXKrWlqvq37nty2puyoXc9cAPGZxiPZO
 vu14GU5398og1+RS0MnWN8okxTkjH7yRjbqoAQCxVfqZg+SMBp/IFkwSKa4mg=
X-Received: by 2002:a5d:5f52:0:b0:4f1:5645:637 with SMTP id
 ffacd0b85a97d-4f156450750mr27199999f8f.5.1798646801481; 
 Wed, 30 Dec 2026 08:06:41 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4efe6eb15bbsm64776468f8f.42.2026.12.30.08.06.41
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 30 Dec 2026 08:06:41 -0800 (PST)
X-Google-Original-From: =?UTF-8?Q?R=C4=83zvan_Cojocaru_=28Code_Review=29?=
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Wed, 30 Dec 2026 16:06:40 +0000
To: Steffan Karger <steffan@karger.me>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: comment
X-Gerrit-PatchSet: 2
X-Gerrit-Change-Id: Ica7bf6b06145a2fb944ae6eb40741611d60e2ffb
X-Gerrit-Change-Number: 2513
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2513?usp=email>
X-Gerrit-Commit: f209e2283a171a7c7c2bbb475cc8d76a1cedc4d6
X-Gerrit-Comment-Date: Wed, 30 Dec 2026 16:06:40 +0000
In-Reply-To: <gerrit.1798639605000.Ica7bf6b06145a2fb944ae6eb40741611d60e2ffb@gerrit.openvpn.net>
References: <gerrit.1798639605000.Ica7bf6b06145a2fb944ae6eb40741611d60e2ffb@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk4NjM5NjA1MDAwLkljYTdiZjZiMDYxNDVhMmZiOTQ0YWU2ZWI0MDc0MTYxMWQ2MGUyZmZiQGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <ef02996a9dc8ca141f140ac95d8bbf5096a8cffb-EmailReviewComments-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xiwCO-000000006Ui-127k
Subject: [Openvpn-devel] [M] Change in openvpn[master]: Add a security
 policy and threat model
X-BeenThere: openvpn-devel@lists.sourceforge.net
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: <openvpn-devel.lists.sourceforge.net>
List-Archive: <http://sourceforge.net/mailarchive/forum.php?forum_name=openvpn-devel>
List-Post: <mailto:openvpn-devel@lists.sourceforge.net>
List-Help: <mailto:openvpn-devel-request@lists.sourceforge.net?subject=help>
List-Subscribe: <https://lists.sourceforge.net/lists/listinfo/openvpn-devel>, 
 <mailto:openvpn-devel-request@lists.sourceforge.net?subject=subscribe>
From: =?UTF-8?Q?R=C4=83zvan_Cojocaru_=28Code_Review=29?= via Openvpn-devel
 <openvpn-devel@lists.sourceforge.net>
Reply-To: razvanc@mailbox.org, arne-openvpn@rfc2549.org,
 openvpn-devel@lists.sourceforge.net, steffan@karger.me, gert@greenie.muc.de
Cc: =?UTF-8?Q?R=C4=83zvan_Cojocaru_=28Code_Review=29?= <gerrit@openvpn.net>,
 openvpn-devel <openvpn-devel@lists.sourceforge.net>,
 Arne Schwabe <arne-openvpn@rfc2549.org>
Content-Type: multipart/mixed; boundary="===============0073225704368719027=="
X-Spam-Status: No, score=-4.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============0073225704368719027==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="3gjHn+MU6Hg="; charset=UTF-8

--3gjHn+MU6Hg=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Attention is currently required from: Arne Schwabe, Gert Doering, Steffan K=
arger=2E

R=C4=83zvan Cojocaru has posted comments on this change by Steffa=
n Karger=2E ( https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2513?usp=3Demail )=


Change subject: Add a security policy and threat model
=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E


Patch Set 2: Code-Review+1


-=
- 
To view, visit https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2513?usp=3Dema=
il
To unsubscribe, or for help writing mail filters, visit https://gerrit=
=2Eopenvpn=2Enet/settings?usp=3Demail

Gerrit-MessageType: comment
Gerrit-P=
roject: openvpn
Gerrit-Branch: master
Gerrit-Change-Id: Ica7bf6b06145a2fb94=
4ae6eb40741611d60e2ffb
Gerrit-Change-Number: 2513
Gerrit-PatchSet: 2
Gerrit=
-Owner: Steffan Karger <steffan@karger=2Eme>
Gerrit-Reviewer: Arne Schwabe =
<arne-openvpn@rfc2549=2Eorg>
Gerrit-Reviewer: Gert Doering <gert@greenie=2E=
muc=2Ede>
Gerrit-Reviewer: R=C4=83zvan Cojocaru <razvanc@mailbox=2Eorg>
Ger=
rit-CC: openvpn-devel <openvpn-devel@lists=2Esourceforge=2Enet>
Gerrit-Atte=
ntion: Steffan Karger <steffan@karger=2Eme>
Gerrit-Attention: Arne Schwabe =
<arne-openvpn@rfc2549=2Eorg>
Gerrit-Attention: Gert Doering <gert@greenie=
=2Emuc=2Ede>
Gerrit-Comment-Date: Wed, 30 Dec 2026 16:06:40 +0000
Gerrit-Ha=
sComments: No
Gerrit-Has-Labels: Yes

--3gjHn+MU6Hg=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: Arne Schwabe, Gert Doering, Steffan Karger=2E </p>
<p=
>R=C4=83zvan Cojocaru has posted comments on this change by Steffan Karger=
=2E</p><p>Patch set 2:<span style=3D"border-radius: 3px; display: inline-bl=
ock; margin: 0 2px; padding: 4px;background-color: #d4ffd4;">Code-Review +1=
</span></p><p><a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2513?us=
p=3Demail">View Change</a></p><ul style=3D"list-style: none; padding: 0;"><=
/ul><p>To view, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+=
/2513?usp=3Demail">change 2513</a>=2E To unsubscribe, or for help writing m=
ail filters, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/settings?usp=
=3Demail">settings</a>=2E</p><div itemscope itemtype=3D"http://schema=2Eorg=
/EmailMessage"><div itemscope itemprop=3D"action" itemtype=3D"http://schema=
=2Eorg/ViewAction"><link itemprop=3D"url" href=3D"https://gerrit=2Eopenvpn=
=2Enet/c/openvpn/+/2513?usp=3Demail"/><meta itemprop=3D"name" content=3D"Vi=
ew Change"/></div></div>

<div style=3D"display:none"> Gerrit-MessageType: =
comment </div>
<div style=3D"display:none"> Gerrit-Project: openvpn </div>
=
<div style=3D"display:none"> Gerrit-Branch: master </div>
<div style=3D"dis=
play:none"> Gerrit-Change-Id: Ica7bf6b06145a2fb944ae6eb40741611d60e2ffb </d=
iv>
<div style=3D"display:none"> Gerrit-Change-Number: 2513 </div>
<div sty=
le=3D"display:none"> Gerrit-PatchSet: 2 </div>
<div style=3D"display:none">=
 Gerrit-Owner: Steffan Karger &lt;steffan@karger=2Eme&gt; </div>
<div style=
=3D"display:none"> Gerrit-Reviewer: Arne Schwabe &lt;arne-openvpn@rfc2549=
=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit-Reviewer: Gert Doerin=
g &lt;gert@greenie=2Emuc=2Ede&gt; </div>
<div style=3D"display:none"> Gerri=
t-Reviewer: R=C4=83zvan Cojocaru &lt;razvanc@mailbox=2Eorg&gt; </div>
<div =
style=3D"display:none"> Gerrit-CC: openvpn-devel &lt;openvpn-devel@lists=2E=
sourceforge=2Enet&gt; </div>
<div style=3D"display:none"> Gerrit-Attention:=
 Steffan Karger &lt;steffan@karger=2Eme&gt; </div>
<div style=3D"display:no=
ne"> Gerrit-Attention: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </di=
v>
<div style=3D"display:none"> Gerrit-Attention: Gert Doering &lt;gert@gre=
enie=2Emuc=2Ede&gt; </div>
<div style=3D"display:none"> Gerrit-Comment-Date=
: Wed, 30 Dec 2026 16:06:40 +0000 </div>
<div style=3D"display:none"> Gerri=
t-HasComments: No </div>
<div style=3D"display:none"> Gerrit-Has-Labels: Ye=
s </div>

</body></html>
--3gjHn+MU6Hg=--


--===============0073225704368719027==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============0073225704368719027==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============0073225704368719027==--

